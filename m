From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cable: init at 0.10.9
Date: Fri, 12 Jun 2026 23:06:55 +0000
Message-ID: <530353.rc3406680770@nixpkgs.nixlore.dev>
In-Reply-To: <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev> <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353#discussion_r3406680770
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260612230655.LLHZqHvoMpDHWV-JhhGKcw-_OT4Cc2YiYu7IegpqbbA@z>

> diff --git a/pkgs/by-name/ca/cable/package.nix b/pkgs/by-name/ca/cable/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +python3.pkgs.buildPythonApplication (finalAttrs: {
> +  pname = "cable";
> +  version = "0.10.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "magillos";
> +    repo = "Cable";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```

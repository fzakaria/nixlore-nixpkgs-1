From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awatcher: init at 0.3.0
Date: Sun, 11 Feb 2024 00:15:07 +0000
Message-ID: <287858.rc1485380701@nixpkgs.nixlore.dev>
In-Reply-To: <287858.patch.dd723b0155eb@nixpkgs.nixlore.dev>
References: <287858@nixpkgs.nixlore.dev> <287858.patch.dd723b0155eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287858#discussion_r1485380701
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awatcher/package.nix b/pkgs/by-name/aw/awatcher/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    pname = "awatcher";
> +    version = "0.2.4";
> +
> +    src = fetchFromGitHub {
> +    owner = "2e3s";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-S8midiPRk9GR2iNH1nIwTWzHuiyEHjaysuG406SF8FQ=";

```suggestion
    hash = "sha256-S8midiPRk9GR2iNH1nIwTWzHuiyEHjaysuG406SF8FQ=";
```

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isw: init at 0.3.0
Date: Tue, 24 Sep 2024 14:24:33 +0000
Message-ID: <344212.rc1773459263@nixpkgs.nixlore.dev>
In-Reply-To: <344212.patch.c162d85e5dad@nixpkgs.nixlore.dev>
References: <344212@nixpkgs.nixlore.dev> <344212.patch.c162d85e5dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344212#discussion_r1773459263
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/isw/default.nix b/pkgs/tools/misc/isw/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "isw";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "thom-cameron";
> +    repo = pname;

```suggestion
    repo = "isw";
```

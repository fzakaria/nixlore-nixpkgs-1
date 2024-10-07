From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot: init at 1.5.8
Date: Mon, 07 Oct 2024 12:18:19 +0000
Message-ID: <346844.rc1790115753@nixpkgs.nixlore.dev>
In-Reply-To: <346844.patch.c2b559af4728@nixpkgs.nixlore.dev>
References: <346844@nixpkgs.nixlore.dev> <346844.patch.c2b559af4728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346844#discussion_r1790115753
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "coroot";
> +  version = "1.5.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "coroot";
> +    repo = pname;

```suggestion
    repo = "coroot";
```

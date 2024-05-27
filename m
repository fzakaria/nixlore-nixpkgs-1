From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shoutrrr: init at 0.8.0
Date: Mon, 27 May 2024 09:10:53 +0000
Message-ID: <315038.rc1615750855@nixpkgs.nixlore.dev>
In-Reply-To: <315038.patch.d5a3e9d2df8c@nixpkgs.nixlore.dev>
References: <315038@nixpkgs.nixlore.dev> <315038.patch.d5a3e9d2df8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315038#discussion_r1615750855
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/shoutrrr/default.nix b/pkgs/applications/misc/shoutrrr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +buildGoModule rec {
> +  pname = "shoutrrr";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "containrrr";
> +    repo = "shoutrrr";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

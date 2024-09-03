From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms: init at 1.6.0
Date: Tue, 03 Sep 2024 12:06:41 +0000
Message-ID: <338575.rc1741940586@nixpkgs.nixlore.dev>
In-Reply-To: <338575.patch.7d95d63b8507@nixpkgs.nixlore.dev>
References: <338575@nixpkgs.nixlore.dev> <338575.patch.7d95d63b8507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338575#discussion_r1741940586
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dms/package.nix b/pkgs/by-name/dm/dms/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {
> +  pname = "dms";
> +  version = "1.6.0";
> +  src = fetchFromGitHub {
> +    owner = "anacrolix";
> +    repo = pname;

```suggestion
    repo = "dms";
```

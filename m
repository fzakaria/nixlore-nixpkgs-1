From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sat, 28 Dec 2024 18:04:58 +0000
Message-ID: <368427.rc1898960015@nixpkgs.nixlore.dev>
In-Reply-To: <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1898960015
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  libGL,
> +  libsecret,
> +}:
> +let
> +  version = "3";
> +  src = fetchgit {
> +    url = "https://gitlab.futo.org/videostreaming/Grayjay.Desktop";
> +    rev = version;

This *should* fix it.

```suggestion
    tag = version;
```

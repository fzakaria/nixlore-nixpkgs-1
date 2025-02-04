From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashrat: 1.22 -> 1.23 and refactor
Date: Tue, 04 Feb 2025 19:40:27 +0000
Message-ID: <379338.rc1941790190@nixpkgs.nixlore.dev>
In-Reply-To: <379338.patch.06514608e1ba@nixpkgs.nixlore.dev>
References: <379338@nixpkgs.nixlore.dev> <379338.patch.06514608e1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379338#discussion_r1941790190
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hashrat/package.nix b/pkgs/by-name/ha/hashrat/package.nix
> @@ -2,43 +2,42 @@
> [...]
> +  meta = {
>      description = "Command-line hash-generation utility";
>      mainProgram = "hashrat";
>      longDescription = ''
>        Hashing tool supporting md5,sha1,sha256,sha512,whirlpool,jh and hmac versions of these.
>        Includes recursive file hashing and other features.
>      '';
>      homepage = "http://www.cjpaget.co.uk/Code/Hashrat";

At least for me this URL does not work. Maybe use the Github Repo as `homepage`

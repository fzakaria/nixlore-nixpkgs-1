From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oama: wrap binary with libsecret and gpg optionally
Date: Mon, 28 Apr 2025 06:19:56 +0000
Message-ID: <401420.rc2062955879@nixpkgs.nixlore.dev>
In-Reply-To: <401420.rc2062705819@nixpkgs.nixlore.dev>
References: <401420@nixpkgs.nixlore.dev> <401420.rc2062705819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401420#discussion_r2062955879
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oama/package.nix b/pkgs/by-name/oa/oama/package.nix
> @@ -3,17 +3,38 @@
> [...]
>      description = "OAuth credential MAnager";
>      homepage = "https://github.com/pdobsan/oama";
>      maintainers = with lib.maintainers; [ aidalgol ];
>  
>      passthru.updateScript = ./update.sh;
> +
> +    buildDepends = [
> +      makeWrapper

Thanks for the suggestion, it seems to work fine!

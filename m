From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchhg: use `lib.extendMkDerivation` and support `<pkg>.overrideAttrs`
Date: Tue, 08 Jul 2025 21:22:02 +0000
Message-ID: <423539.rc2193464856@nixpkgs.nixlore.dev>
In-Reply-To: <423539.patch.3d7b28826986@nixpkgs.nixlore.dev>
References: <423539@nixpkgs.nixlore.dev> <423539.patch.3d7b28826986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423539#discussion_r2193464856
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -193,6 +193,9 @@ cffc27daf06c77c0d76bc35d24b929cb9d68c3c9
>  # nixos/kanidm: inherit lib, nixfmt
>  8f18393d380079904d072007fb19dc64baef0a3a
>  
> +# fetchhg: format after refactoring with lib.extendMkDerivation and make overridable (#423539)
> +34a5b1eb23129f8fb62c677e3760903f6d43228f

I think it's fine to just format in the commit that you did this and squash together.

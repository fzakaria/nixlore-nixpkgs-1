From: "alikindsys" <alikindsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etterna: init at 0.74.3
Date: Thu, 13 Mar 2025 14:28:58 +0000
Message-ID: <389089.rc1993655700@nixpkgs.nixlore.dev>
In-Reply-To: <389089.rc1993009024@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev> <389089.rc1993009024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089#discussion_r1993655700
X-GitHub-Login: alikindsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-zzCk6axISswfTAk7rRha5HFzIHQ0AjpAZyAWzH+Cn1s=";
> +  };
> +
> +  patches = [ ./fix-download-manager.patch ];
> +
> +  nativeBuildInputs = [
> +    clang

I don't think this specifically requires clang, moreso then my system uses clang and I put that there and forgot to remove it. Thanks for the reviews.

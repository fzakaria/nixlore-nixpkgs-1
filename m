From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 09:17:10 +0000
Message-ID: <282133.rc1460318219@nixpkgs.nixlore.dev>
In-Reply-To: <282133.rc1460099506@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.rc1460099506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460318219
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/fastcap/default.nix b/pkgs/applications/science/physics/fastcap/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  };
> +
> +  patches = [
> +    ./patches/fastcap-mulGlobal.patch
> +    ./patches/fastcap-mulSetup.patch
> +  ];
> +
> +  buildInputs = [ ghostscript texlive ];

Yes, you are right. I'll change that.

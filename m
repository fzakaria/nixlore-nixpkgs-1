From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtnbdbackup: init at 2.18
Date: Tue, 07 Jan 2025 16:42:52 +0000
Message-ID: <368514.rc1905764592@nixpkgs.nixlore.dev>
In-Reply-To: <368514.patch.3fcaaee36bf6@nixpkgs.nixlore.dev>
References: <368514@nixpkgs.nixlore.dev> <368514.patch.3fcaaee36bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368514#discussion_r1905764592
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtnbdbackup/package.nix b/pkgs/by-name/vi/virtnbdbackup/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "virtnbdbackup";
> +    tag = "v${version}";
> +    hash = "sha256-0ZM3Xu3CbAuN60d0L32odNu9DfnOEDx3X03mFpDFZ6Y=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +

Is there a reason for the extraneous newline here?

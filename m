From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k8sgpt: 0.3.30 -> 0.3.41; move to by-name
Date: Mon, 28 Oct 2024 04:04:26 +0000
Message-ID: <348479.rc1818347753@nixpkgs.nixlore.dev>
In-Reply-To: <348479.patch.abbf712c7718@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev> <348479.patch.abbf712c7718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479#discussion_r1818347753
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k8/k8sgpt/package.nix b/pkgs/by-name/k8/k8sgpt/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "k8sgpt";
> +    rev = "v${version}";
> +    hash = "sha256-p53gVpFhxr60OEZSASRU5KX7TkWzYCDAvG9aQj2NFHI=";
> +  };
> +
> +  vendorHash = "sha256-9H6E1JUbxfcx3Baithu9Jr6MpxfuKE+XWz7HrTCdxA8=";
> +
> +  # https://nixos.org/manual/nixpkgs/stable/#var-go-CGO_ENABLED

You don't have to write this

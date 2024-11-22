From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequin: init at 0.2.0
Date: Fri, 22 Nov 2024 21:53:48 +0000
Message-ID: <358034.rc1854770834@nixpkgs.nixlore.dev>
In-Reply-To: <358034.patch.cac396db249b@nixpkgs.nixlore.dev>
References: <358034@nixpkgs.nixlore.dev> <358034.patch.cac396db249b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358034#discussion_r1854770834
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequin/package.nix b/pkgs/by-name/se/sequin/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "sequin";
> +    rev = "v${version}";
> +    hash = "sha256-QWbpX5HKX+pE/HdmqQ6dmSHZ17cFbOWVDD/s7QcrtK0=";
> +  };
> +
> +  vendorHash = "sha256-eaWmYSPVTKtDnK/HMKzzDExKLtsXdkcALVZevMxDv+w=";
> +
> +  meta = with lib; {

`with lib` is deprecated #208242

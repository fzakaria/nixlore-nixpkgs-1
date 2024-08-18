From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-alertmanager: init at 0.3.0
Date: Sun, 18 Aug 2024 21:42:30 +0000
Message-ID: <335409.rc1721067596@nixpkgs.nixlore.dev>
In-Reply-To: <335409.patch.ac2b5954c35a@nixpkgs.nixlore.dev>
References: <335409@nixpkgs.nixlore.dev> <335409.patch.ac2b5954c35a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335409#discussion_r1721067596
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfy-alertmanager/package.nix b/pkgs/by-name/nt/ntfy-alertmanager/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  vendorHash = "sha256-WKImEc7FvZm/6noC2+Lz4g+ASFEuRBE8nzTEDbXaWic=";
> +
> +  meta = with lib; {
> +    description = "A bridge between ntfy and Alertmanager.";
> +    homepage = "https://git.xenrox.net/~xenrox/ntfy-alertmanager";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ fpletz ];

It's ok to add me as a maintainer since I will be probably using it. :) I have a custom `ntfy-alertmanager`  written in Rust that I don't want to maintain myself anymore anyway. If you want, you can also add yourself as maintainer..

From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1fps: init at 0.1.10
Date: Sun, 08 Sep 2024 10:31:25 +0000
Message-ID: <333281.rc1749176028@nixpkgs.nixlore.dev>
In-Reply-To: <333281.rc1749049716@nixpkgs.nixlore.dev>
References: <333281@nixpkgs.nixlore.dev> <333281.rc1749049716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333281#discussion_r1749176028
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/1f/1fps/package.nix b/pkgs/by-name/1f/1fps/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    xorg.libXi
> +  ];
> +
> +  meta = {
> +    description = "Encrypted Screen Sharing";
> +    homepage = "https://1fps.video";
> +    license = lib.licenses.fsl11Asl20;
> +    maintainers = with lib.maintainers; [ renesat ];

That's also in the direction of keeping the original name. That way you don't have to add this field.

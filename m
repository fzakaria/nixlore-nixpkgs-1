From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qspeakers: init at 1.6.9
Date: Sun, 10 Dec 2023 13:13:55 +0000
Message-ID: <273206.rc1421748594@nixpkgs.nixlore.dev>
In-Reply-To: <273206.rc1421744827@nixpkgs.nixlore.dev>
References: <273206@nixpkgs.nixlore.dev> <273206.rc1421744827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273206#discussion_r1421748594
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qspeakers/package.nix b/pkgs/by-name/qs/qspeakers/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "A loudspeaker enclosure designer";
> +    homepage = "https://github.com/be1/qspeakers";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +  };

Thanks, I missed that

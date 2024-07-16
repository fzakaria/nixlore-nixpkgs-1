From: "andreasuvoss" <andreasuvoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli-extensions.application-insights: init at 1.2.1
Date: Tue, 16 Jul 2024 12:04:36 +0000
Message-ID: <326386.rc1679271317@nixpkgs.nixlore.dev>
In-Reply-To: <326386.rc1678799888@nixpkgs.nixlore.dev>
References: <326386@nixpkgs.nixlore.dev> <326386.rc1678799888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326386#discussion_r1679271317
X-GitHub-Login: andreasuvoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
> @@ -38,6 +38,18 @@
>      meta.maintainers = with lib.maintainers; [ obreitwi ];
>    };
>  
> +  application-insights = mkAzExtension rec {

Done!

From: "Sobte" <Sobte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Tue, 28 May 2024 17:18:26 +0000
Message-ID: <315274.rc1617653795@nixpkgs.nixlore.dev>
In-Reply-To: <315274.rc1617134805@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev> <315274.rc1617134805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274#discussion_r1617653795
X-GitHub-Login: Sobte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/windows-fonts/default.nix b/pkgs/data/fonts/windows-fonts/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      };
> +    };
> +in
> +{
> +  windows11 = windows-fonts {
> +    pname = "windows11-fonts";
> +    version = "10.0.22631.2428-2";
> +    url = "https://software-static.download.prss.microsoft.com/dbazure/888969d5-f34g-4e03-ac9d-1f9786c66749/22631.2428.231001-0608.23H2_NI_RELEASE_SVC_REFRESH_CLIENTENTERPRISEEVAL_OEMRET_x64FRE_en-us.iso";

This pkgs attempts to download fonts directly from Microsoft, by
retrieving selective parts of the Windows 10 Enterprise 90-day evaluation edition.

visit: https://www.microsoft.com/en-us/evalcenter/evaluate-windows-10-enterprise
iso file: https://www.microsoft.com/en-us/evalcenter/download-windows-10-enterprise

win11 is the same as above

visit: https://www.microsoft.com/en-us/evalcenter/evaluate-windows-11-enterprise
iso file: https://www.microsoft.com/en-us/evalcenter/download-windows-11-enterprise

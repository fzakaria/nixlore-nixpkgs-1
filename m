From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Sat, 09 Aug 2025 14:47:15 +0000
Message-ID: <315274.rc2264788749@nixpkgs.nixlore.dev>
In-Reply-To: <315274.r3103059472@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev> <315274.r3103059472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274#discussion_r2264788749
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/windows-fonts/default.nix b/pkgs/data/fonts/windows-fonts/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +in
> +{
> +  windows11-fonts = windows-fonts {
> +    pname = "windows11-fonts";
> +    version = "10.0.22631.2428-2";
> +    url = "https://software-static.download.prss.microsoft.com/dbazure/888969d5-f34g-4e03-ac9d-1f9786c66749/22631.2428.231001-0608.23H2_NI_RELEASE_SVC_REFRESH_CLIENTENTERPRISEEVAL_OEMRET_x64FRE_en-us.iso";
> +    hash = "sha256-yNvJa2HQTIsB+vbOB5T98zllx7NQ6qPrHmaXAZkClFw=";
> +    desc = "Microsoft Windows 11 fonts";

Would this end up being `Some TrueType fonts from Microsoft Windows 11 fonts` with "fonts" twice? Is that intended?

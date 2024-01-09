From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weasis: init at 4.2.1
Date: Tue, 09 Jan 2024 03:18:58 +0000
Message-ID: <277646.rc1445585947@nixpkgs.nixlore.dev>
In-Reply-To: <277646.rc1445511103@nixpkgs.nixlore.dev>
References: <277646@nixpkgs.nixlore.dev> <277646.rc1445511103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277646#discussion_r1445585947
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  meta = {
> +    description = "Multipurpose standalone and web-based DICOM viewer with a highly modular architecture";
> +    homepage = "https://weasis.org";
> +    # Using changelog from releases as it is more accurate
> +    changelog = "https://github.com/nroduit/Weasis/releases/tag/v${version}";
> +    license = with lib.licenses; [ asl20 epl20 ];
> +    maintainers = [ lib.maintainers.wolfangaukang ];
> +    platforms = [ "x86_64-linux" ];

The plan was to add all of the supported platforms, but that would be shooting myself in the foot if I'm going to maintain it. So I left the above in case someone wanted to run in their corresponding platform, but as you said, they can add it later then.

From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peakperf: init at 1.17-unstable-2024-10-07
Date: Sun, 29 Dec 2024 09:17:31 +0000
Message-ID: <366989.rc1899093180@nixpkgs.nixlore.dev>
In-Reply-To: <366989.rc1899092498@nixpkgs.nixlore.dev>
References: <366989@nixpkgs.nixlore.dev> <366989.rc1899092498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366989#discussion_r1899093180
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peakperf/package.nix b/pkgs/by-name/pe/peakperf/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  versionCheckProgram = "${placeholder "out"}/bin/peakperf";
> +
> +  meta = {
> +    homepage = "https://github.com/Dr-Noob/peakperf";
> +    description = "Achieve peak performance on x86 CPUs and NVIDIA GPUs";
> +    mainProgram = "peakperf";
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    platforms = [ "x86_64-linux" ];

@GaetanLepage According to README. It only supports nvidia gpu and x86 cpu. It use avx.

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peakperf: init at 1.17-unstable-2024-10-07
Date: Sun, 29 Dec 2024 09:12:48 +0000
Message-ID: <366989.rc1899092498@nixpkgs.nixlore.dev>
In-Reply-To: <366989.patch.33b717475894@nixpkgs.nixlore.dev>
References: <366989@nixpkgs.nixlore.dev> <366989.patch.33b717475894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366989#discussion_r1899092498
X-GitHub-Login: GaetanLepage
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

Is it really only compatible with `x86_64-linux` ?

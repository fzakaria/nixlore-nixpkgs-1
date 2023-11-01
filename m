From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 01 Nov 2023 19:52:26 +0000
Message-ID: <263375.rc1379268164@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1378139381@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1378139381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1379268164
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpu-energy-meter/default.nix b/pkgs/tools/misc/cpu-energy-meter/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  postInstall = ''
> +    install -Dm444 -t $out/etc/udev/rules.d $src/debian/additional_files/59-msr.rules
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool for measuring energy consumption of Intel CPUs";
> +    homepage = "https://github.com/sosy-lab/cpu-energy-meter";
> +    changelog = "https://github.com/sosy-lab/cpu-energy-meter/blob/c528f65/CHANGELOG.md#cpu-energy-meter-12";

Fixed in 2808b9721c4a

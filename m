From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: fix netcfg.systemd_resolved option
Date: Fri, 27 Mar 2026 10:51:59 +0000
Message-ID: <396940.rc3000297927@nixpkgs.nixlore.dev>
In-Reply-To: <396940.rc2995796894@nixpkgs.nixlore.dev>
References: <396940@nixpkgs.nixlore.dev> <396940.rc2995796894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396940#discussion_r3000297927
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1198,6 +1198,7 @@ in
>    opentabletdriver = runTest ./opentabletdriver.nix;
>    opentelemetry-collector = runTest ./opentelemetry-collector.nix;
>    openvscode-server = runTest ./openvscode-server.nix;
> +  openvpn3 = handleTest ./openvpn3 { };

Great! Fixed it

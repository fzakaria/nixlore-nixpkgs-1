From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: fix netcfg.systemd_resolved option
Date: Thu, 26 Mar 2026 15:24:34 +0000
Message-ID: <396940.rc2995796894@nixpkgs.nixlore.dev>
In-Reply-To: <396940.patch.9dba89a9d0c8@nixpkgs.nixlore.dev>
References: <396940@nixpkgs.nixlore.dev> <396940.patch.9dba89a9d0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396940#discussion_r2995796894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1198,6 +1198,7 @@ in
>    opentabletdriver = runTest ./opentabletdriver.nix;
>    opentelemetry-collector = runTest ./opentelemetry-collector.nix;
>    openvscode-server = runTest ./openvscode-server.nix;
> +  openvpn3 = handleTest ./openvpn3 { };

New tests must use runTest

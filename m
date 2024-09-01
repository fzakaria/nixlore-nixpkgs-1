From: "Underknowledge" <Underknowledge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-redfish-exporter: init at 0.11.0
Date: Sun, 01 Sep 2024 08:30:04 +0000
Message-ID: <336384.rc1740005237@nixpkgs.nixlore.dev>
In-Reply-To: <336384.rc1735503087@nixpkgs.nixlore.dev>
References: <336384@nixpkgs.nixlore.dev> <336384.rc1735503087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336384#discussion_r1740005237
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix b/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "-X 'main.BuildDate=unknown'"
> +  ];
> +
> +  # Todo?
> +  #   passthru.tests = { inherit (nixosTests.prometheus-exporters) redfish; };
> +  # https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/prometheus-exporters.nix
> +
> +  meta = with lib; {

Done!, Thanks a lot!

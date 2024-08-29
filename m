From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-redfish-exporter: init at 0.11.0
Date: Thu, 29 Aug 2024 02:55:08 +0000
Message-ID: <336384.rc1735503087@nixpkgs.nixlore.dev>
In-Reply-To: <336384.patch.6f73ee094bc6@nixpkgs.nixlore.dev>
References: <336384@nixpkgs.nixlore.dev> <336384.patch.6f73ee094bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336384#discussion_r1735503087
X-GitHub-Login: Pandapip1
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

`meta = with lib; {` is an anti-pattern. Remove the `with lib`.

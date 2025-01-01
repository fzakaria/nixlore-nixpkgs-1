From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grav: init at 1.7.48 (also add service module)
Date: Wed, 01 Jan 2025 23:05:23 +0000
Message-ID: <361808.rc1900474313@nixpkgs.nixlore.dev>
In-Reply-To: <361808.rc1900111337@nixpkgs.nixlore.dev>
References: <361808@nixpkgs.nixlore.dev> <361808.rc1900111337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361808#discussion_r1900474313
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -411,6 +411,7 @@ in {
>    grafana = handleTest ./grafana {};
>    grafana-agent = handleTest ./grafana-agent.nix {};
>    graphite = handleTest ./graphite.nix {};
> +  grav = handleTest ./web-apps/grav.nix {};

Fixed.

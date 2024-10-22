From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-klipper-exporter: init at v0.11.2
Date: Tue, 22 Oct 2024 20:10:26 +0000
Message-ID: <348187.rc1811321412@nixpkgs.nixlore.dev>
In-Reply-To: <348187.rc1810019214@nixpkgs.nixlore.dev>
References: <348187@nixpkgs.nixlore.dev> <348187.rc1810019214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348187#discussion_r1811321412
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/klipper-exporter.nix b/pkgs/servers/monitoring/prometheus/klipper-exporter.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "prometheus-klipper-exporter";
> +  version = "0.11.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "scross01";
> +    repo = pname;

I always forget about this!

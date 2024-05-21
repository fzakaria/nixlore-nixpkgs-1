From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafanaPlugins.grafana-oncall-app: init at 1.5.1
Date: Tue, 21 May 2024 19:31:48 +0000
Message-ID: <291853.rc1608859089@nixpkgs.nixlore.dev>
In-Reply-To: <291853.patch.254dbdcc6296@nixpkgs.nixlore.dev>
References: <291853@nixpkgs.nixlore.dev> <291853.patch.254dbdcc6296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291853#discussion_r1608859089
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
> @@ -0,0 +1,19 @@
> +{ grafanaPlugin, lib }:
> +
> +grafanaPlugin rec {
> +  pname = "grafana-oncall-app";
> +  version = "1.3.106";

v1.5.0 has been released a week ago

https://github.com/grafana/oncall/releases/tag/v1.5.0

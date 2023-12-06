From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafanaPlugins: use API to generate plugins.nix
Date: Wed, 06 Dec 2023 02:38:51 +0000
Message-ID: <272033.c1841992033@nixpkgs.nixlore.dev>
In-Reply-To: <272033@nixpkgs.nixlore.dev>
References: <272033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272033#issuecomment-1841992033
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My remaining concern here is that we lose information about licenses; https://grafana.com/legal/plugins/?plcmt=footer claims that it needs to be one of the listed AGPL-compatible licenses, but I don't think it's particularly easy for us to determine _which one_ from the Grafana API. I'm also not sure whether this also applies to Grafana's own plugins published in the catalog...

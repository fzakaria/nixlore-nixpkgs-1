From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafanaPlugins: use API to generate plugins.nix
Date: Thu, 07 Dec 2023 09:30:26 +0000
Message-ID: <272033.c1844992571@nixpkgs.nixlore.dev>
In-Reply-To: <272033@nixpkgs.nixlore.dev>
References: <272033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272033#issuecomment-1844992571
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukegb correct, this is the only downside of this approach. All of grafana's own plugins are licensed apache2, which is why I set the license to apache2 in `grafana-plugin.nix`.

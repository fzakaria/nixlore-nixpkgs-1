From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-image-renderer: 3.11.0 -> 3.11.1
Date: Sat, 20 Jul 2024 12:41:48 +0000
Message-ID: <328646.c2241141013@nixpkgs.nixlore.dev>
In-Reply-To: <328646@nixpkgs.nixlore.dev>
References: <328646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328646#issuecomment-2241141013
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw using `provisionGrafana` with `http_addr` in Grafana being an IPv6 address is broken: https://github.com/grafana/grafana/issues/90712

Workaround is to set `callback_url` yourself with `mkForce` to a hostname.

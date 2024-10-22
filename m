From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-klipper-exporter: init at v0.11.2
Date: Tue, 22 Oct 2024 09:00:52 +0000
Message-ID: <348187.c2428691186@nixpkgs.nixlore.dev>
In-Reply-To: <348187@nixpkgs.nixlore.dev>
References: <348187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348187#issuecomment-2428691186
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am choosing to ignore the `nixpkgs-vet` advice here, given the way the Prometheus packages are currently grouped. I think it is more appropriate to keep this grouping and await an automated migration than begin to scatter the exporters between the current Prometheus directory and the appropriate `by-name` directory.

Not all of them are grouped in there. There are also some in by-name. I think it would be better for new ones to go into by-name, so we don't need to migrate even more packages.

From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-klipper-exporter: init at v0.11.2
Date: Sun, 13 Oct 2024 03:21:44 +0000
Message-ID: <348187.c2408802812@nixpkgs.nixlore.dev>
In-Reply-To: <348187@nixpkgs.nixlore.dev>
References: <348187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348187#issuecomment-2408802812
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am choosing to ignore the `nixpkgs-vet` advice here, given the way the Prometheus packages are currently grouped. I think it is more appropriate to keep this grouping and await an automated migration than begin to scatter the exporters between the current Prometheus directory and the appropriate `by-name` directory.

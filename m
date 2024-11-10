From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: move to by-name
Date: Sun, 10 Nov 2024 22:33:12 +0000
Message-ID: <355086.c2466963395@nixpkgs.nixlore.dev>
In-Reply-To: <355086@nixpkgs.nixlore.dev>
References: <355086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355086#issuecomment-2466963395
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This line](https://github.com/NixOS/nixpkgs/blob/8209b0d9b9b0d8dd27f96c1a79c8cd4e304b9604/pkgs/servers/invidious/update.sh#L54) is failing since the move to `by-name`.

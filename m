From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Fri, 15 Nov 2024 21:04:03 +0000
Message-ID: <344289.c2479920176@nixpkgs.nixlore.dev>
In-Reply-To: <344289@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#issuecomment-2479920176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try adding `rustPlatform.bindgenHook` to `nativeBuildInputs` instead ?

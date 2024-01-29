From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: introduce options to set a sort-key for systemd-boot entries
Date: Mon, 29 Jan 2024 14:05:51 +0000
Message-ID: <283547.c1914763997@nixpkgs.nixlore.dev>
In-Reply-To: <283547@nixpkgs.nixlore.dev>
References: <283547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283547#issuecomment-1914763997
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are you using the bootspec to convey the `sort-key`? This means that the `sort-key` will be set per generation, is that what you want and if yes can you explain the advantages compared to setting it for all generations?

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 18 Nov 2024 22:38:59 +0000
Message-ID: <313497.c2484281204@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2484281204
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you planning to support flakes? With the C++ version we wouldn't have to rely on `builtins.getFlake`

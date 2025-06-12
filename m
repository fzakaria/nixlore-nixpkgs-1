From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcpc: 20070122 -> 0.52.1
Date: Thu, 12 Jun 2025 15:05:05 +0000
Message-ID: <415347.c2967216351@nixpkgs.nixlore.dev>
In-Reply-To: <415347@nixpkgs.nixlore.dev>
References: <415347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415347#issuecomment-2967216351
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you patch out the nix store paths from the desktop entry? https://specifications.freedesktop.org/autostart-spec/latest/ will copy them to a different folder where the references risk going stale

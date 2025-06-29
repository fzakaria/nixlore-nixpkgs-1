From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickshell: fails to launch on aarch64-linux
Date: Sun, 29 Jun 2025 04:12:30 +0000
Message-ID: <420685.c3016281166@nixpkgs.nixlore.dev>
In-Reply-To: <420685@nixpkgs.nixlore.dev>
References: <420685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420685#issuecomment-3016281166
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, wrong command. `nix build --expr '(import <nixpkgs> {}).callPackage ./default.nix {}' --impure`

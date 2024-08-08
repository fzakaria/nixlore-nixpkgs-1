From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Thu, 08 Aug 2024 09:16:19 +0000
Message-ID: <332501.c2275344241@nixpkgs.nixlore.dev>
In-Reply-To: <332501@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#issuecomment-2275344241
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM overall, but it seems that `nix-shell maintainers/scripts/update.nix --argstr package sysdig-cli-scanner` generates a `sysdig-cli-scanner.versions.nix` in the wrong directory?

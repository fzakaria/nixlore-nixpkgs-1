From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: 1.6.4 -> 1.6.5, opensnitch-ui: 1.6.4 -> 1.6.5
Date: Sat, 10 Feb 2024 13:30:11 +0000
Message-ID: <276468.c1937008143@nixpkgs.nixlore.dev>
In-Reply-To: <276468@nixpkgs.nixlore.dev>
References: <276468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276468#issuecomment-1937008143
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try setting `meta.buildDocsInSandbox = false` in `nixos/modules/services/security/opensnitch.nix`?

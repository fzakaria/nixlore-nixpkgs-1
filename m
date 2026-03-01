From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.system-features cannot be appended to while keeping the default values
Date: Sun, 01 Mar 2026 04:19:02 +0000
Message-ID: <379764.c3979064283@nixpkgs.nixlore.dev>
In-Reply-To: <379764@nixpkgs.nixlore.dev>
References: <379764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379764#issuecomment-3979064283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix is not an argument in the module system. You probably want to prepend nix with config.

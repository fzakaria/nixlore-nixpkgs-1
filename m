From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "warning: system.stateVersion is not set" with no channels configured
Date: Wed, 03 Apr 2024 04:13:06 +0000
Message-ID: <300925.c2033495630@nixpkgs.nixlore.dev>
In-Reply-To: <300925@nixpkgs.nixlore.dev>
References: <300925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300925#issuecomment-2033495630
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error was actually coming from somewhere else (a PXE boot image built inside configuration.nix).

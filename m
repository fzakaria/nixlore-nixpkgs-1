From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add configuration name customisation
Date: Tue, 29 Apr 2025 08:06:38 +0000
Message-ID: <402584.c2837874403@nixpkgs.nixlore.dev>
In-Reply-To: <402584@nixpkgs.nixlore.dev>
References: <402584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402584#issuecomment-2837874403
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possible hack for this is to alter `system.nixos.distroName`, as that is parsed as the first argument for the `title` of each entry in the `systemd-boot` builder script.

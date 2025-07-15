From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth: .so not working with PAM on aarch64-linux
Date: Tue, 15 Jul 2025 20:58:38 +0000
Message-ID: <386392.c3075624059@nixpkgs.nixlore.dev>
In-Reply-To: <386392@nixpkgs.nixlore.dev>
References: <386392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386392#issuecomment-3075624059
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, on the pi zero 2 I'm having this problem with, switching to sudo-rs fixes it (`security.sudo-rs.enable = true;`). I guess that implies that the way original sudo is built has changed subtly? I assume the 'right' fix is probably to force static linking with libgcc somehow..

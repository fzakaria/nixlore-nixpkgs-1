From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tlp-1.7.0: fails to start - systemctl complains about the service file
Date: Sun, 20 Oct 2024 15:17:32 +0000
Message-ID: <349759.c2425040143@nixpkgs.nixlore.dev>
In-Reply-To: <349759@nixpkgs.nixlore.dev>
References: <349759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349759#issuecomment-2425040143
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ercao can you expand on your fix? AFAIS #348774 didn't change any makeflags? Why should the `makeFlags` change how the `systemd` file is generated?

They were changed upstream https://github.com/linrunner/TLP/commit/d0d1231960bb790d1efd39427ab299e57edeb069

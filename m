From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jotta-cli: missing run_jottad command
Date: Tue, 02 Apr 2024 14:46:35 +0000
Message-ID: <300063.c2032248867@nixpkgs.nixlore.dev>
In-Reply-To: <300063@nixpkgs.nixlore.dev>
References: <300063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300063#issuecomment-2032248867
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`run_jottad` is bundled with the AUR, Debian and RPM releases. Looks like it sets up a `systemd` service that runs `jottad`. For Nix, we should consider declaring a similar service in a NixOS or Home Manager module instead.

I can look into this, but should mention that I'm no longer using `jotta-cli`. Ideally, someone who needs and uses such a service should maintain it (and the package). So if anyone else wants to take a stab at this, please do :)

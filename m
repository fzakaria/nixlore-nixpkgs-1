From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-pulse.service does not activate from its socket
Date: Sun, 13 Oct 2024 02:00:29 +0000
Message-ID: <348155.c2408782301@nixpkgs.nixlore.dev>
In-Reply-To: <348155@nixpkgs.nixlore.dev>
References: <348155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348155#issuecomment-2408782301
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably have a broken symlink in ~/.config/systemd. Try clearing that out.

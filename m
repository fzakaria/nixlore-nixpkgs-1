From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add withLogTrace option
Date: Tue, 24 Oct 2023 21:14:51 +0000
Message-ID: <262952.c1778050730@nixpkgs.nixlore.dev>
In-Reply-To: <262952@nixpkgs.nixlore.dev>
References: <262952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262952#issuecomment-1778050730
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain what this does? The description in systemd's `meson_options.txt` isn't very helpful:
> 
> > enable low level debug logging

Yes, basically `systemd` runs with a high debug level in the console. Useful to debug situations where the `systemd` messages are unclear, it helped me debug credentials problems.

From: "technobaboo" <technobaboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Thu, 14 Nov 2024 22:06:20 +0000
Message-ID: <316975.c2477501295@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2477501295
X-GitHub-Login: technobaboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i honestly have no clue what's happening here, the way stardust works is that the server creates a unix domain socket at `$XDG_RUNTIME_DIR/stardust-0` and `$XDG_RUNTIME_DIR/wayland-<lowest free number>` and monado/wivrn make `$XDG_RUNTIME_DIR/monado_comp_ipc` there and then the stardust clients, wayland apps, openxr runtime libraries, etc. connect to those and send messages.

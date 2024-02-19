From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.etc.overlay.enable crashes systemd when doing switch-to-configuration test
Date: Mon, 19 Feb 2024 22:32:19 +0000
Message-ID: <287261.c1953233234@nixpkgs.nixlore.dev>
In-Reply-To: <287261@nixpkgs.nixlore.dev>
References: <287261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287261#issuecomment-1953233234
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it's reusing the same loop device when mounting the new overlay...

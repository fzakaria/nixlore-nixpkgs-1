From: "starptr" <starptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: avfoundation crashes when launching from application bundle
Date: Sat, 21 Dec 2024 02:45:52 +0000
Message-ID: <366964.c2557964898@nixpkgs.nixlore.dev>
In-Reply-To: <366964@nixpkgs.nixlore.dev>
References: <366964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366964#issuecomment-2557964898
X-GitHub-Login: starptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a bit more, and it looks like `/nix/store/mk4icr52417z61l25dqkpfrryxfassi9-mpv-0.39.0/Applications/mpv.app` does work correctly. So I believe the mpv-with-scripts wrapper breaks avfoundation.

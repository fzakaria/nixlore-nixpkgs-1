From: "radiclestar" <radiclestar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After update to 23.11 audio input exhibits weird behaviour
Date: Sat, 06 Dec 2025 01:58:23 +0000
Message-ID: <275431.c3619202311@nixpkgs.nixlore.dev>
In-Reply-To: <275431@nixpkgs.nixlore.dev>
References: <275431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275431#issuecomment-3619202311
X-GitHub-Login: radiclestar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting this bug in 26.05.20251205.42e29df (Yarara)

- deleting ~/.local/state/wireplumber and rebooting worked for me
- deleting ~/.config/systemd/ was no effect

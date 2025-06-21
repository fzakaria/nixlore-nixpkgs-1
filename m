From: "bcye" <bcye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: woeusbgui fails to start (package "woeusb-ng")
Date: Sat, 21 Jun 2025 19:14:41 +0000
Message-ID: <291932.c2993730105@nixpkgs.nixlore.dev>
In-Reply-To: <291932@nixpkgs.nixlore.dev>
References: <291932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291932#issuecomment-2993730105
X-GitHub-Login: bcye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It must be started with sudo directly. If started without sudo it will prompt for a password, but fail regardless. Running `sudo woeusbgui` fixed the issue for me.

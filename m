From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscaled: missing runtime dependency `su`
Date: Fri, 27 Sep 2024 14:22:22 +0000
Message-ID: <344803.c2379401836@nixpkgs.nixlore.dev>
In-Reply-To: <344803@nixpkgs.nixlore.dev>
References: <344803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344803#issuecomment-2379401836
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so I was thinking of maybe solving this in the module instead. There we could use the wrapper...
I would just add it to the PATH of the systemd service.

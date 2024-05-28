From: "RooSoft" <RooSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/loki: add network.target to after
Date: Tue, 28 May 2024 15:08:40 +0000
Message-ID: <315380.r2083121098@nixpkgs.nixlore.dev>
In-Reply-To: <315380@nixpkgs.nixlore.dev>
References: <315380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315380#pullrequestreview-2083121098
X-GitHub-Login: RooSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works with microVM... without that fix, Loki seems to start before the machine even gets and IP and crashes instantly without retrying anything.

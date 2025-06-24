From: "sleepy-nols" <sleepy-nols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich-machine-learning: huggingface-hub permissions error
Date: Tue, 24 Jun 2025 15:36:24 +0000
Message-ID: <418799.c3000992215@nixpkgs.nixlore.dev>
In-Reply-To: <418799@nixpkgs.nixlore.dev>
References: <418799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418799#issuecomment-3000992215
X-GitHub-Login: sleepy-nols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds plausible although it seems strange to me that `/var/empty` is "unset" in nixos. The workaround also works for me. :)

I guess the right way would be to define a home directory for the user in the module or package itself?

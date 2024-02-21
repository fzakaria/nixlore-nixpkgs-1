From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] filebrowser: 2.23.0 -> 2.28.0, add service module
Date: Wed, 21 Feb 2024 17:32:05 +0000
Message-ID: <289750.c1957417112@nixpkgs.nixlore.dev>
In-Reply-To: <289750@nixpkgs.nixlore.dev>
References: <289750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289750#issuecomment-1957417112
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like a good method, it still feels a bit weird but I'm not sure there's a better way. For the socket path, `/run/filebrowser.sock` would also work, I just don't know about the permissions. I tried setting the socket to that, but it failed off permissions, which is why I thought it needed its own directory created by systemd. Reading through Postgrey's module, I don't really see how they solve this issue but clearly they do.

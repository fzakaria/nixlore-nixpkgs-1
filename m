From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: Create real docker socket instead of symlink
Date: Mon, 22 Apr 2024 15:57:56 +0000
Message-ID: <305803.c2070009628@nixpkgs.nixlore.dev>
In-Reply-To: <305803@nixpkgs.nixlore.dev>
References: <305803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305803#issuecomment-2070009628
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick fix!
Like you said, race conditions are hard to test, but with your change applied after a couple of reboots, I haven't seen the issue come up again.

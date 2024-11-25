From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: fix nix-prefetch-* on macOS
Date: Mon, 25 Nov 2024 18:20:54 +0000
Message-ID: <358685.c2498733712@nixpkgs.nixlore.dev>
In-Reply-To: <358685@nixpkgs.nixlore.dev>
References: <358685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358685#issuecomment-2498733712
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that rather that’s just an API change that they didn’t properly update all the callers of. I still think it is a Nix bug.

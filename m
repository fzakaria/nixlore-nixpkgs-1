From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roslyn-ls: readonly filesystem error (on NixOS) because of cache folder created in nix store
Date: Fri, 24 Jan 2025 10:01:22 +0000
Message-ID: <376199.c2612124413@nixpkgs.nixlore.dev>
In-Reply-To: <376199@nixpkgs.nixlore.dev>
References: <376199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376199#issuecomment-2612124413
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, correct me if I'm wrong, but it seems like the server is not crashing. See that below the exception it printed the socket it created.
It fails to write the cache, right, this is a problem that should be solved somehow. But the server works as-is. I use it on a daily basis, so it's not critical.

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: add meta.mainProgram
Date: Tue, 30 Jul 2024 19:00:24 +0000
Message-ID: <331134.r2208460579@nixpkgs.nixlore.dev>
In-Reply-To: <331134@nixpkgs.nixlore.dev>
References: <331134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331134#pullrequestreview-2208460579
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why? udiskie is the daemon, but udiskie-{u,}mount are the CLIs to interact with.

I don't think this fits guidelines. Use `lib.getExe'` if you need a specific binary.

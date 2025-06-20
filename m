From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.36-17736-c86a25079 -> 0.0.37
Date: Fri, 20 Jun 2025 00:56:33 +0000
Message-ID: <417625.c2989512563@nixpkgs.nixlore.dev>
In-Reply-To: <417625@nixpkgs.nixlore.dev>
References: <417625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417625#issuecomment-2989512563
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version could possibly be found some "About RPCS3" window and used for reporting game compatibility upstream. I think it makes more sense to record the revision in `postFetch` in `src` with `leaveDotGit=true`. Examples in nixpkgs are plentiful.

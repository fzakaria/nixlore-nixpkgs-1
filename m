From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2, http-parser: Fix Windows Build
Date: Fri, 24 Nov 2023 14:13:26 +0000
Message-ID: <269326.c1825733795@nixpkgs.nixlore.dev>
In-Reply-To: <269326@nixpkgs.nixlore.dev>
References: <269326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269326#issuecomment-1825733795
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a spurious failure because staging? At least it looks like a timeout and the backport I already made (to try out, and because conflicts will prevent the automatic one from working) passed CI fine.

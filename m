From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost187: Fix ABI detection for empty 'os.platform'
Date: Tue, 29 Apr 2025 13:49:08 +0000
Message-ID: <401486.c2839002338@nixpkgs.nixlore.dev>
In-Reply-To: <401486@nixpkgs.nixlore.dev>
References: <401486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401486#issuecomment-2839002338
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When building `nixVersions.nix_2_28` I'm getting the same link failures about `jump_fcontext` as in #181160. Is there a solution? Probably by applying a similar fix?

My commit should fix the same problem as your commit, see original patch

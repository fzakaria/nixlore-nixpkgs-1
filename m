From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin: use external Raylib instead of vendored
Date: Fri, 25 Jul 2025 10:20:50 +0000
Message-ID: <422677.c3117211189@nixpkgs.nixlore.dev>
In-Reply-To: <422677@nixpkgs.nixlore.dev>
References: <422677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422677#issuecomment-3117211189
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The RAYLIB_SHARED variable isn't used anymore. Whatever the Nix environment provides (shared or not) is imported and used correctly in Odin. As far as I know anyway.

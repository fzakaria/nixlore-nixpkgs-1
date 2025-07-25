From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gren: 0.4.5 -> 0.6.1
Date: Fri, 25 Jul 2025 19:47:43 +0000
Message-ID: <401729.c3120137929@nixpkgs.nixlore.dev>
In-Reply-To: <401729@nixpkgs.nixlore.dev>
References: <401729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401729#issuecomment-3120137929
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, I forgot this PR also adds to you the maintainer list.

In that case, please create two commits instead:
- the first should be `maintainers: add robinheghan` which contains only the change to `maintainer-list.nix`
- the second one should be `gren: 0.4.5 -> 0.6.0` with all other changes.

After that I think we're good to go.

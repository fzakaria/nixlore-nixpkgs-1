From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stage-2-init: fix false positives for RO Nix store mounts
Date: Mon, 20 Jan 2025 08:15:00 +0000
Message-ID: <375257.c2601706433@nixpkgs.nixlore.dev>
In-Reply-To: <375257@nixpkgs.nixlore.dev>
References: <375257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375257#issuecomment-2601706433
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 @shlevy @edolstra You three touched this code last :-)

If I didn't think of any edgecases here from taking the last thing mounted over the store, let me know, but I'm pretty sure the regex is correct. (Of note, bash regexes match ^$ at the beginning and end of the string, not the line).

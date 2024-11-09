From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.gettext: fixup clang compilation
Date: Sat, 09 Nov 2024 06:23:42 +0000
Message-ID: <354682.c2466075238@nixpkgs.nixlore.dev>
In-Reply-To: <354682@nixpkgs.nixlore.dev>
References: <354682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354682#issuecomment-2466075238
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this may be unnecessary since https://github.com/NixOS/nixpkgs/pull/279197 merged, tho it is currently in the staging branch. can probably just drop all of the `useLLVM` specific code now.

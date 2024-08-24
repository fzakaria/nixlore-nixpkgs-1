From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Sat, 24 Aug 2024 10:03:44 +0000
Message-ID: <335666.c2308298213@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#issuecomment-2308298213
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, yes, sorry, I completely forgot about this quirk when I’ve suggested using `[[ -v var ]]` test. See also https://stackoverflow.com/a/58261136
Perhaps we can check whether variable is defined with `declare -p var` (i.e. add an `else` branch for the check that we already have).

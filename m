From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzfse: modernize derivation
Date: Thu, 17 Oct 2024 06:45:10 +0000
Message-ID: <348766.c2418658892@nixpkgs.nixlore.dev>
In-Reply-To: <348766@nixpkgs.nixlore.dev>
References: <348766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348766#issuecomment-2418658892
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be better if each change would be made in a separate commit here, such as nixfmt, removing `with lib`, etc.

nixfmt? I did no such thing. My alphabetization just happened to coincide; the package was already fmted.
Please point me to where it says `with lib` should be a separate commit, because by that format, replacing rec with finalAttrs should be a separate commit as well.

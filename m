From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate various Python packages pinned to pre-2020 unstable commits
Date: Sun, 25 May 2025 18:19:23 +0000
Message-ID: <410837.c2907986614@nixpkgs.nixlore.dev>
In-Reply-To: <410837@nixpkgs.nixlore.dev>
References: <410837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410837#issuecomment-2907986614
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. I went through the rev dep list top down. Apart from `softlayer` which @mweinelt pointed out, none of the rev deps updated past using these libraries.

Arguably the functionality of `pylddwrap` is trivial, that project itself is unmaintained for the past three years. It does have a maintainer in nixpkgs (cc @thiagokokada). It does however also depend on two of the potentially problematic libraries, making me consider a drop (including its then-unused dependencies).

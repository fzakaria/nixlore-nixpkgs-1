From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Fri, 16 Aug 2024 19:01:16 +0000
Message-ID: <325926.c2294010551@nixpkgs.nixlore.dev>
In-Reply-To: <325926@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#issuecomment-2294010551
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I've fixed `krb5-config --prefix` to point to `krb5.lib` instead of `krb5` (with binaries). This allowed me to *drop* a commit that fixed `perl538Packages.AuthenKrb5Admin`. I moved the commit for `python3Packages.k5test` to #335186 because it doesn't need to be in this PR.

This makes `krb5.dev` more-or-less identical to what `libkrb5.dev` is currently in `master`.

From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 20:22:23 +0000
Message-ID: <325926.c2221371560@nixpkgs.nixlore.dev>
In-Reply-To: <325926@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#issuecomment-2221371560
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I could, instead of renaming `libkrb5 -> krb5`, do `libkrb5 -> krb5.lib` if you prefer? That is slightly lossy since `krb5.lib.override` doesn't exist, but it would work for the vast majority of cases.

EDIT: I suppose that doesn't have `pkgconfig` and thus might work for fewer things than I imagined. The few places I've tried it, however, don't seem to mind the missing `pkgconfig`.

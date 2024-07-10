From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 19:43:14 +0000
Message-ID: <325926.c2221290140@nixpkgs.nixlore.dev>
In-Reply-To: <325926@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#issuecomment-2221290140
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I originally wanted to do it that way, but it seemed tricky to build `krb5` in such a way that it wouldn't build the libraries but would reuse them from a different derivation. It doesn't even really support building the libraries separately without manual intervention. We could hack it in, I'm sure, but as you say, this seemed easier and still quite a bit better than what we have now.

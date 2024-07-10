From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 20:05:09 +0000
Message-ID: <325926.c2221334540@nixpkgs.nixlore.dev>
In-Reply-To: <325926@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#issuecomment-2221334540
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@de11n Yeah makes sense. I am not sure what level of remaining you have done so far, but we *could* let some `krb5` vs `libkrb5` distinctions in other packages (with the alias) linger in case we find a way of just building the binaries afterwards.

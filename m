From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: temporarily ignore sema-escaping-with
Date: Sat, 27 Jul 2024 17:01:51 +0000
Message-ID: <330454.c2254200745@nixpkgs.nixlore.dev>
In-Reply-To: <330454@nixpkgs.nixlore.dev>
References: <330454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330454#issuecomment-2254200745
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested:
1. No error reported by nixf (`[]`), works fine
2. nixf only reports unrelated errors, works fine
3. nixf reports matching error and unrelated errors, only unrelated errors are shown
4. nixf reports matching error only, returning `[]`, can pass `[[ "$(...)" == '[]' ]]`

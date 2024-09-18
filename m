From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/sunshine: fix test
Date: Wed, 18 Sep 2024 14:41:44 +0000
Message-ID: <342813.c2358667111@nixpkgs.nixlore.dev>
In-Reply-To: <342813@nixpkgs.nixlore.dev>
References: <342813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342813#issuecomment-2358667111
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is still wrong with pairing even after this change:
https://logs.ofborg.org/?attempt_id=c883962c-ad3b-4107-9919-089a2d72670a&key=nixos%2Fnixpkgs.342813
```text
(finished: must succeed: curl --fail --insecure -u sunshine:sunshine -d '{"pin": "1234"}' https://localhost:47990/api/pin, in 0.16 seconds)
moonlight: waiting for Executing request.*phrase=pairchallenge to appear on console
moonlight # 00:00:04 - Qt Critical: Incorrect PIN
```

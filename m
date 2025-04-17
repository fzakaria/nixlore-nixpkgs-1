From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.11.3 -> 3.12.0
Date: Thu, 17 Apr 2025 20:18:53 +0000
Message-ID: <399385.c2813937366@nixpkgs.nixlore.dev>
In-Reply-To: <399385@nixpkgs.nixlore.dev>
References: <399385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399385#issuecomment-2813937366
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix` starts failing 2 tests:

```
Summary of Failures:

  3/194 libutil-tests / nix-util-tests                                      FAIL            0.24s   exit status 1
  4/194 libstore-tests / nix-store-tests                                    FAIL            0.26s   exit status 1
```

Converting to draft.

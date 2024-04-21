From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redict: init at 7.3.0
Date: Sun, 21 Apr 2024 22:54:31 +0000
Message-ID: <300049.c2068239647@nixpkgs.nixlore.dev>
In-Reply-To: <300049@nixpkgs.nixlore.dev>
References: <300049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300049#issuecomment-2068239647
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no `nixosTests.redict`:

```
$ nix build --no-link -f. redict.tests.redict
error: attribute 'redict' missing
       at pkgs/by-name/re/redict/package.nix:83:27:
           82|
           83|   passthru.tests.redict = nixosTests.redict;
             |                           ^
           84|
       Did you mean redis?
```

Should the test be dropped? Or maybe `redis` one should be adapted?

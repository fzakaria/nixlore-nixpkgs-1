From: "S1M1S" <S1M1S@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waveterm: init v0.7.6
Date: Sun, 29 Sep 2024 01:55:10 +0000
Message-ID: <330918.c2381060343@nixpkgs.nixlore.dev>
In-Reply-To: <330918@nixpkgs.nixlore.dev>
References: <330918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330918#issuecomment-2381060343
X-GitHub-Login: S1M1S
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the failing check is because Marin-Kitagawa has not been added to maintainers?

```
error: undefined variable 'Marin-Kitagawa'

       at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/by-name/wa/waveterm/package.nix:46:39:

           45|     license = licenses.asl20;
           46|     maintainers = with maintainers; [ Marin-Kitagawa ];
             |                                       ^
           47|     platforms = [        
```

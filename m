From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: package from source
Date: Sun, 31 Dec 2023 15:45:56 +0000
Message-ID: <261139.c1872979241@nixpkgs.nixlore.dev>
In-Reply-To: <261139@nixpkgs.nixlore.dev>
References: <261139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261139#issuecomment-1872979241
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron-bin is not "the default". That would be just  `electron`.

31 Dec 2023 04:54:27 Lucas Eduardo ***@***.***>:

> 
> ***@***.**** commented on this pull request.
> 
> ----------------------------------------
> 
> In pkgs/by-name/br/bruno/package.nix[https://github.com/NixOS/nixpkgs/pull/261139#discussion_r1438802864]:
> 
>> +let
> +  electron = electron-bin;
> +in
> 
> Only convenience. I was testing with different electron versions at first and settled for the default one.
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/261139#discussion_r1438802864], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AURNSZNG75MWGHXAYQ4EEY3YMDOXDAVCNFSM6AAAAAA6AVDKYOVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMYTOOJZGYYDMOJSGQ].
> You are receiving this because your review was requested.
> [Tracking image][https://github.com/notifications/beacon/AURNSZIBCH3FAD56E633DQ3YMDOXDA5CNFSM6AAAAAA6AVDKYOWGG33NNVSW45C7OR4XAZNRKB2WY3CSMVYXKZLTORJGK5TJMV32UY3PNVWWK3TUL5UWJTTLIPJIY.gif]
>

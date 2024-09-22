From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-snapshots
Date: Sun, 22 Sep 2024 02:08:25 +0000
Message-ID: <330528.c2365416609@nixpkgs.nixlore.dev>
In-Reply-To: <330528@nixpkgs.nixlore.dev>
References: <330528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330528#issuecomment-2365416609
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I concur with the notion, but there's already a `isSnapshot` override for `vivaldi` package. It's unclear, however, how to properly use it, as it just makes it to try to fetch the same stable version with "unstable" suffix, which fails.
> 
> Error
> ```
> error: builder for '/nix/store/2hm3vg1qmbv57fpvm6zf8mdlrsy0dw5i-vivaldi-snapshot_6.9.3447.41-1_amd64.deb.drv' failed with exit code 1;
>        last 7 log lines:
>        >
>        > trying https://downloads.vivaldi.com/snapshot/vivaldi-snapshot_6.9.3447.41-1_amd64.deb
>        >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>        >                                  Dload  Upload   Total   Spent    Left  Speed
>        >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
>        > curl: (22) The requested URL returned error: 404
>        > error: cannot download vivaldi-snapshot_6.9.3447.41-1_amd64.deb from any mirror
> ```

Can you link me to that override?

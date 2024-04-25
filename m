From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pikepdf
Date: Thu, 25 Apr 2024 01:34:57 +0000
Message-ID: <306651.c2076157344@nixpkgs.nixlore.dev>
In-Reply-To: <306651@nixpkgs.nixlore.dev>
References: <306651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306651#issuecomment-2076157344
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CorbanR I can reproduce the build issue using `nix-build -A python39Packages.pikepdf` on `x86_64-linux`

these do build
```
[kirillvr@tsutenkaku:~/nixpkgs]$ nix-build -A python310Packages.pikepdf
/nix/store/q4q06lrr411qh85sdm6k91mapdqd38fa-python3.10-pikepdf-8.13.0

[kirillvr@tsutenkaku:~/nixpkgs]$ nix-build -A python311Packages.pikepdf
/nix/store/srfyfgn1a39asnf6kq3v004zqg2nayjf-python3.11-pikepdf-8.13.0

[kirillvr@tsutenkaku:~/nixpkgs]$ nix-build -A python312Packages.pikepdf
/nix/store/dlmlcza8fqx2bpx2p9c02vss1gy773xm-python3.12-pikepdf-8.13.0
```

currently only 3.11 and 3.12 build in CI,  are you able to use newer python ?

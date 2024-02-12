From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quartus Lite Missing Dependency
Date: Mon, 12 Feb 2024 18:24:55 +0000
Message-ID: <281402.c1939298791@nixpkgs.nixlore.dev>
In-Reply-To: <281402@nixpkgs.nixlore.dev>
References: <281402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281402#issuecomment-1939298791
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I am not sure if this is the right place the ask it but I wonder if it would be acceptable to add an option to disable/enable quartus and questa. 
Most of the time I only need questa and I used to install it alone when I was on Arch. I am thinking something like this:
```nix
           (pkgs.quartus-prime-lite.override {
             installQuesta = True;
             installQuartus = False;
           })
```
Would something like this be acceptable if I cook up a PR?

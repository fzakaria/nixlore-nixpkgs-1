From: "lavafroth" <lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fuzzy: unstable-2022-11-07 -> unstable-2023-09-14
Date: Mon, 29 Jul 2024 13:33:40 +0000
Message-ID: <330854.c2255965542@nixpkgs.nixlore.dev>
In-Reply-To: <330854@nixpkgs.nixlore.dev>
References: <330854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330854#issuecomment-2255965542
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured, we gotta remove the build dir during the checkPhase. I added the following:
```nix
  checkPhase = ''
    rm -rf build
  '';
```

From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.switchboard: fixed build
Date: Sat, 02 Mar 2024 00:03:51 +0000
Message-ID: <292347.r1912312251@nixpkgs.nixlore.dev>
In-Reply-To: <292347@nixpkgs.nixlore.dev>
References: <292347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292347#pullrequestreview-1912312251
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

An indispensable package, which works.
```r
for (i in 1:250) {
    switchboard(delay = 0.01) %>%
    progress_pikachu(i, maximum = 250)
}
```
![image](https://github.com/NixOS/nixpkgs/assets/8224569/93269ab8-53da-4ce0-9e03-3c8a334cb29f)

Reviewed-by: Kupac <Kupac@users.noreply.github.com>

From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre2: man pages like `pcre2syntax` are not installed
Date: Sun, 13 Oct 2024 06:25:32 +0000
Message-ID: <348167.c2408843616@nixpkgs.nixlore.dev>
In-Reply-To: <348167@nixpkgs.nixlore.dev>
References: <348167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348167#issuecomment-2408843616
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another issue is that I have no idea how I could have found out without asking. But, I guess, I knew about `.man` targets, so now I can just know to try `.devdoc`.

 Maybe we can use nix-locate?
```
  $ nix-locate -r 'man/.*pcre2.*'

pcre2.devdoc                                      7,615 r /nix/store/zlbg60j42j4k1kz3c1xi8g8sghmqflm5-pcre2-10.44-devdoc/share/man/man3/pcre2jit.3.gz
pcre2.devdoc                                      1,525 r /nix/store/zlbg60j42j4k1kz3c1xi8g8sghmqflm5-pcre2-10.44-devdoc/share/man/man3/pcre2imits.3.gz
pcre2.devdoc                                      3,750 r /nix/store/zlbg60j42j4k1kz3c1xi8g8sghmqflm5-pcre2-10.44-devdoc/share/man/man3/pcre2matching.3.gz

```

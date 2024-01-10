From: "ManuelSchneid3r" <ManuelSchneid3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: albert launcher license/distribution issues
Date: Wed, 10 Jan 2024 10:47:32 +0000
Message-ID: <279226.c1884609080@nixpkgs.nixlore.dev>
In-Reply-To: <279226@nixpkgs.nixlore.dev>
References: <279226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279226#issuecomment-1884609080
X-GitHub-Login: ManuelSchneid3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


@eli-schwartz You spread this all over the web. I see that your personal preference is copyleft, however spreading bad press just because you dont like the licencse is not fair and plain immoral imho. The contributions have all been modularized. Licensing is all fine afaik. No infringement. If you think otherwise please let me know and _please_ stop FUD.

> (possibly illegitimately)

```bash
~/albert/plugins $ find .  |while read i ; do git blame "$i" | grep -v "Manuel Schneider" ;done 2> /dev/null |wc -l
1349
```
```bash
~/albert $ find src include | while read i ; do git blame "$i" | grep -v "Manuel Schneider" ;done 2> /dev/null| wc -l
0
``` 

Eli is right in one point though: Distribution is somewhat cumbersome due to the GPL. IANAL but the GPL licensed plugins probably have to go into a separate package simply because the GPL requires it, because afaik GPL is not compatible with non copyleft licenses.

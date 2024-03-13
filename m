From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spell checking broken in Tuba 0.6.3
Date: Wed, 13 Mar 2024 16:34:32 +0000
Message-ID: <295026.c1994908790@nixpkgs.nixlore.dev>
In-Reply-To: <295026@nixpkgs.nixlore.dev>
References: <295026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295026#issuecomment-1994908790
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`iotas` is also affected by the same problem:

```
00:31:16 | spellcheck | WARNING | no installed dictionary for language "en_US" and english, fallback to first language inlanguage list ("he")
```

But it depends on `python3Packages.pygtkspellcheck`, not `libspelling`.

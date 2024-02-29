From: "clushie" <clushie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.8.1 -> 1.9.0
Date: Thu, 29 Feb 2024 10:36:20 +0000
Message-ID: <287805.c1970852916@nixpkgs.nixlore.dev>
In-Reply-To: <287805@nixpkgs.nixlore.dev>
References: <287805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287805#issuecomment-1970852916
X-GitHub-Login: clushie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof Sorry I just double checked the commit and it should basically be `wmenu` and `dmenu` now 🙈, dmenu is still used to generate a list of executables in `$PATH` 

```
readlink -f `which dmenu_path`
/nix/store/hb7qbfbfdz5xw12fd9b37vyhkrcl6yd0-dmenu-5.2/bin/dmenu_path
```

Ah omg didn't realize this had the merged icon sorry

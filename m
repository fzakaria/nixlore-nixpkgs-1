From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pineflash: init at 0.5.5
Date: Wed, 01 Jan 2025 08:20:09 +0000
Message-ID: <369458.c2566904147@nixpkgs.nixlore.dev>
In-Reply-To: <369458@nixpkgs.nixlore.dev>
References: <369458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369458#issuecomment-2566904147
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the previous PR seems stalled with unresolved issues, I intend to move forward with this one.
***
**Todo before this is ready for review:**
- [x] Merge in desktop item from gh-243312
  - ~~Seems like upstream has a .desktop file, need to check why that’s not being installed~~
- [x] Merge in Darwin-specific fixes from gh-243312
  - The substitutes should be included, but I am not familiar enough with Darwin and can’t personally test on Darwin to know which of the buildInputs are necessary; for now, I’ve left them out.
- [x] Re-test
- [x] Find out if @Janik-Haag still wishes to be listed as a maintainer for PineFlash
    - I was unaware as a new contributor, but it seems they [have left Nix](https://github.com/NixOS/nixpkgs/pull/323901) as a whole due to drama.
    - I have kept them as ‘Co-authored-by’, since I have integrated nontrivial parts of their PR into this one and I feel that is the most correct git history.

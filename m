From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix and simplify stylesheets for the manuals, fix nrd bug
Date: Thu, 14 Mar 2024 15:34:24 +0000
Message-ID: <295847.r1937068629@nixpkgs.nixlore.dev>
In-Reply-To: <295847@nixpkgs.nixlore.dev>
References: <295847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295847#pullrequestreview-1937068629
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Discussed this in the docs team meeting today:

Looks like there's a minor problem with examples (in the NixOS manual here):
![image](https://github.com/NixOS/nixpkgs/assets/20525370/bf7fdccc-c997-4906-b568-18975aba6a86)

Whereas [before](http://web.archive.org/web/20240108135431/https://nixos.org/manual/nixos/stable/) it was
![image](https://github.com/NixOS/nixpkgs/assets/20525370/067db76c-1d0d-499b-91d2-1cbe7bd7fb02)

Also make sure to check the options listing, it's a separate page that perhaps uses separate CSS classes.

---

And some potential future improvements
- Less rounded corners
- No shadow for code samples
- Improve header font size, especially in `lib`, might need some adjustments to `font-size`, or switching it to `rem` instead of percentages (cc @hsjobeki)

  ![image](https://github.com/NixOS/nixpkgs/assets/20525370/e8158671-f658-44f1-97d8-8a43361a9025)

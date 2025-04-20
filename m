From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] box2d: 2.4.2 -> 3.1.0
Date: Sun, 20 Apr 2025 16:24:18 +0000
Message-ID: <340470.c2817242234@nixpkgs.nixlore.dev>
In-Reply-To: <340470@nixpkgs.nixlore.dev>
References: <340470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340470#issuecomment-2817242234
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have ended up opening a PR adding [box2d-lite](https://github.com/erincatto/box2d-lite): https://github.com/NixOS/nixpkgs/pull/400336.
However, it seems unmaintained (last commit is from 6 years ago) and **it does not correspond to the latest 2.x box2d release anyway**.
Indeed, [box2d v2.4.2](https://github.com/erincatto/box2d/releases/tag/v2.4.2) has been released on Aug. 2024 and named _"Final release of version 2"_.

In the end, I have added `box2d_2` (targeting v2.4.2) in this PR.
It was actually necessary to get LibreOffice building (which is [incompatible with Box2d >=3.0](https://ask.libreoffice.org/t/after-upgrading-24-2-5-2-to-24-8-0-3-links-in-a-line-with-an-initial-hebrew-characters-are-not-shown/109814/2)).

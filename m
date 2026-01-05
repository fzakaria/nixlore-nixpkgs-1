From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: 0.9 -> 1.0rc1
Date: Mon, 05 Jan 2026 13:15:23 +0000
Message-ID: <381881.c3710375863@nixpkgs.nixlore.dev>
In-Reply-To: <381881@nixpkgs.nixlore.dev>
References: <381881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381881#issuecomment-3710375863
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fgaz's decision to [hold this update](https://github.com/NixOS/nixpkgs/pull/381881#discussion_r1975795740) seemed reasonable.

Can we revisit this? I don't know why upstream still consider 1.0 to be unstable, but at this point 1.0rc2 is probably a better choice for most users.

I get why we'd hold this if 1.0 felt imminent, but it's been a year since we [thought](https://github.com/NixOS/nixpkgs/pull/381881#discussion_r1975795740) it was weeks away.

---

Alternatively, we could consider introducing a second versioned package:
- `openrgb` alias for `openrgb_1_0`
- `openrgb_1_0` using 1.0rc2
- `openrgb_0_9` using 0.9

Although, this is uncommon for leaf packages.

---

EDIT: https://github.com/NixOS/nixpkgs/pull/477198

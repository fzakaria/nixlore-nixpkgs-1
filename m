From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l-utils: 1.24.1 -> 1.30.0
Date: Sun, 22 Jun 2025 17:13:40 +0000
Message-ID: <408927.c2994329603@nixpkgs.nixlore.dev>
In-Reply-To: <408927@nixpkgs.nixlore.dev>
References: <408927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408927#issuecomment-2994329603
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @MisileLab , I have to apologize!  I've spent the last week preparing the same update (well, for 1.30.1), and I haven't looked for a similar pull request until half an hour ago.

It turned out updating `v4l-utils` is not that easy: They moved to Meson and incorporated `edid-decode` which causes a lot of changes with this update.

I have now taken the liberty to submit my updates as own pull request: https://github.com/NixOS/nixpkgs/pull/419046  Please tell me if you oppose this move; since you submitted your update earlier, I would grant your pull-request priority in that case.  Otherwise, I'd be grateful if you could take a look and possibly submit a review.

---

Edit: Oh, I'm too slow.  Nevermind :-)

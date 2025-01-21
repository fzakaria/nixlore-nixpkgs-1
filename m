From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taglib: 1.13.1 -> 2.0.2, taglib_1: init at 1.13.1
Date: Tue, 21 Jan 2025 14:24:45 +0000
Message-ID: <373837.c2604878809@nixpkgs.nixlore.dev>
In-Reply-To: <373837@nixpkgs.nixlore.dev>
References: <373837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373837#issuecomment-2604878809
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doing a proper review for the bump was not possible for me, fetching all the deps & rebuilding everything that relies on gst-plugins-good is too much for my drive. I've instead just grepped for taglib, identified & built the derivations as best as I could, and fixed them / pinned them to the older taglib as needed.

FWIW, I have included the taglib 2.x update in my local checkout for about a month already, and the only failure I noticed thus far is the libvlc one you already fix here. I think just checking all direct dependents of taglib will already uncover >90% of breakage. Certainly good enough for then merging into `staging`.

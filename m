From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glog: 0.6.0 -> 0.7.1
Date: Wed, 16 Oct 2024 13:55:57 +0000
Message-ID: <289608.c2416924555@nixpkgs.nixlore.dev>
In-Reply-To: <289608@nixpkgs.nixlore.dev>
References: <289608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289608#issuecomment-2416924555
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj Good finds for the fixes.

The `sed -i 52i` with offsets will not be very reliable if upstream changes.

Would it be possible to rewrite them with [`substituteInPlace`](https://nixos.org/manual/nixpkgs/stable/#fun-substitute) with `--replace-fail`, so we can get a good error when upstream diverges so the patch no longer applies?

Thank you!

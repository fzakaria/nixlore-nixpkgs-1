From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Sun, 08 Dec 2024 10:39:08 +0000
Message-ID: <347965.c2525582537@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2525582537
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat so I haven't had time to look into this so far, may I ask what has changed your stance on

> I'm not too fond of /usr/lib/locale/locale-archive, as the format of those files wasn't always the same. Maybe it won't behave too bad though. I agree that the current patch behaves weird (though I haven't verified your claims really).

Would like to understand the reasoning behind this :)

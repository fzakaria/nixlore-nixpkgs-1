From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: 3.3.0 -> 4.0.0
Date: Wed, 07 Aug 2024 22:51:18 +0000
Message-ID: <332479.c2274480288@nixpkgs.nixlore.dev>
In-Reply-To: <332479@nixpkgs.nixlore.dev>
References: <332479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332479#issuecomment-2274480288
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's wait with merging this after #333090. There is no hurry with upgrade to 4.0.0 and the other PR contains changes that might be useful to users of the old version. Given the incompatibility of the versions, it would be useful to have #333090 in both old and new versions.

(I would mark this as a draft, but I don't seem to have permissions for that)

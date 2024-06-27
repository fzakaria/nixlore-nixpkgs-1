From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.4.0 -> 1.4.1
Date: Thu, 27 Jun 2024 16:01:42 +0000
Message-ID: <316178.c2195097552@nixpkgs.nixlore.dev>
In-Reply-To: <316178@nixpkgs.nixlore.dev>
References: <316178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316178#issuecomment-2195097552
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former would correspond to `/head` rather than `/merge`, so the latter was trying to build the whole broken stdenv bootstrap stuff currently on `staging` (because that’s the target of this PR), whereas the branch itself was presumably based on an earlier revision of `master` for easy testing (I didn’t actually check, but that’s how I do it).

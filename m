From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: check-by-name fails when editing a merged PR
Date: Sun, 28 Jul 2024 03:56:59 +0000
Message-ID: <330543.c2254333247@nixpkgs.nixlore.dev>
In-Reply-To: <330543@nixpkgs.nixlore.dev>
References: <330543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330543#issuecomment-2254333247
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think there's an easy way to fix it, but I also don't think we need to, since this is mostly cosmetic

true. tho it looks like my change is now sitting in the staging queue with failed tests -- now marked with red X -- but the change passed eval and should be well tested (cmake change with patches to cmake and meson) and built almost 40% of attributes that have cmake in `nativeBuildInputs` as well as stdenv on darwin. i upvoted the github issue. thanks for taking a look -- feel free to close.

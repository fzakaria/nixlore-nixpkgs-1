From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: Remove Qt dependency
Date: Sat, 27 Apr 2024 23:08:22 +0000
Message-ID: <306407.c2081230435@nixpkgs.nixlore.dev>
In-Reply-To: <306407@nixpkgs.nixlore.dev>
References: <306407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306407#issuecomment-2081230435
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've confirmed on my end that pipewire works fine without the mixer using a [similar](https://github.com/uninsane/nixpkgs/compare/master...uninsane:nixpkgs:wip-ffado-cross?expand=1), but not identical patch. the changes here look reasonable, and once this lands i'll rebase what i've got there to make ffado cross compile. then with Mindavi's appstream cross PR i think we'll have the whole suite of basic `wrapGAppsHook4` packages cross compiling out-of-the-box :)

nitpick: since it includes all of the base `ffado`, should it be named `ffado-with-mixer` instead of `ffado-mixer`?

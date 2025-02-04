From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.scipy: 1.14.1 -> 1.15.1
Date: Tue, 04 Feb 2025 13:27:11 +0000
Message-ID: <370923.c2633924962@nixpkgs.nixlore.dev>
In-Reply-To: <370923@nixpkgs.nixlore.dev>
References: <370923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370923#issuecomment-2633924962
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for notifying. I opened the upstream issue:

- https://github.com/scipy/scipy/issues/22466

While writing it, I observed we use an outdated Pythran (0.16.1 instead of the latest 0.17.0). I doubt it will make a difference regarding this failure but since we are already blocked by this failure, maybe we could push a Pythran update to `staging-next` and make it to this `staging-next` cycle?

From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-{web,desktop}: 1.11.91 -> 1.11.95
Date: Wed, 05 Mar 2025 16:26:23 +0000
Message-ID: <381196.c2701449747@nixpkgs.nixlore.dev>
In-Reply-To: <381196@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196#issuecomment-2701449747
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to say that i was indeed able to drop the linter by executing the steps in [`element-desktop`s `i18n` script](https://github.com/element-hq/element-desktop/blob/v1.11.94/package.json#L21) one-by-one, though this might not be as portable as always calling `i18n`...

I also cherry-picked @teutat3s electron34 update from https://github.com/NixOS/nixpkgs/pull/387245. Package builds and works on my `amd64-linux` machine with translation still working correctly, will test on an `aarch64-darwin` later today.

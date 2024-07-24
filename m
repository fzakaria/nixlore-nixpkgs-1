From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue2 failing to find /etc/geoclue/conf.d
Date: Wed, 24 Jul 2024 16:58:03 +0000
Message-ID: <327464.c2248494455@nixpkgs.nixlore.dev>
In-Reply-To: <327464@nixpkgs.nixlore.dev>
References: <327464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327464#issuecomment-2248494455
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the fix is one line, I added it to https://github.com/NixOS/nixpkgs/pull/329654 although the PR is unrelated.

I've decided to use the [home-manager convention](https://github.com/search?q=repo%3Anix-community%2Fhome-manager+.keep&type=code) of an empty `.keep` file placed in the directory.

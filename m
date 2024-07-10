From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Wed, 10 Jul 2024 15:20:37 +0000
Message-ID: <316536.c2220802460@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2220802460
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ToasterUwU, thanks for checking it out !! I actually have some free time for `nodriver` today, so let me see if I can get a quick version out, like you said it should not be too difficult, will respond later tonight with the PR.

To answer your question, yea I think it's definitely not in scope for the python library. Just as `nodriver` and `undetected-chromedriver` don't try to install the browser executable itself, I don't think the nix package should either. IMO, it's up to the user to make sure they have a chromium-based browser executable on their $PATH, just like with the non-nix python libraries.

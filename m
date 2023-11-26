From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 6 is unable to pick up plugins on non-NixOS
Date: Sun, 26 Nov 2023 03:27:18 +0000
Message-ID: <270028.c1826478381@nixpkgs.nixlore.dev>
In-Reply-To: <270028@nixpkgs.nixlore.dev>
References: <270028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270028#issuecomment-1826478381
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how would this work on non-NixOS given that
1. The path includes Qt version and there's nothing to manage that on non-NixOS
2. Setting it globally is likely to break non-nix software

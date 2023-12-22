From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4: 4.0.4 -> 4.0.5
Date: Fri, 22 Dec 2023 09:51:42 +0000
Message-ID: <272837.c1867475555@nixpkgs.nixlore.dev>
In-Reply-To: <272837@nixpkgs.nixlore.dev>
References: <272837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272837#issuecomment-1867475555
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`transmission_4` has been failing on x86_64-darwin ever since this build (according to `hydra-check`): https://hydra.nixos.org/build/241182189 . Let's try to fix it in https://github.com/NixOS/nixpkgs/pull/271650 .

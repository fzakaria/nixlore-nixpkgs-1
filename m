From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-gyp: add missing libtool dependency on Darwin
Date: Mon, 13 Nov 2023 18:00:08 +0000
Message-ID: <266893.c1808717807@nixpkgs.nixlore.dev>
In-Reply-To: <266893@nixpkgs.nixlore.dev>
References: <266893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266893#issuecomment-1808717807
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd rather this be fixed at the buildNpmPackage level with just adding `python3` and `darwin.cctools` by default in `nativeBuildInputs` for `buildNpmPackage` derivations

Would you be interested in contributing this part or would you rather I made a separate PR to do this? (because I've vaguely wanted it for a while and I really think at this point it would be a good idea if nothing else to just avoid confusion)

Thank you for bringing this problem up!

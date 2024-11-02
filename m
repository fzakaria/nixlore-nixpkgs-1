From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: distrho
Date: Sat, 02 Nov 2024 16:21:34 +0000
Message-ID: <348871.c2453038215@nixpkgs.nixlore.dev>
In-Reply-To: <348871@nixpkgs.nixlore.dev>
References: <348871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348871#issuecomment-2453038215
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've been targeting `distrho` for this release's ZHF, and just adding the `-fpermissive` flag is enough to fix the build for now. Still, considering the last release of `-ports` was in 2021, I'm inclined to just drop the package as unmaintained upstream.

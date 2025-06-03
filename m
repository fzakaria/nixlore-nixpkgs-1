From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation: useBootLoader ignores diskSize
Date: Tue, 03 Jun 2025 17:52:41 +0000
Message-ID: <408452.c2936498557@nixpkgs.nixlore.dev>
In-Reply-To: <408452@nixpkgs.nixlore.dev>
References: <408452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408452#issuecomment-2936498557
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yellowhat Yes, this is sadly known behavior. I opened a PR to fix this https://github.com/NixOS/nixpkgs/pull/349624 in October last year

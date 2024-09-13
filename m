From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix expandOnBoot=false and rigid path to nix-path-registration
Date: Fri, 13 Sep 2024 10:44:35 +0000
Message-ID: <341071.c2348634800@nixpkgs.nixlore.dev>
In-Reply-To: <341071@nixpkgs.nixlore.dev>
References: <341071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341071#issuecomment-2348634800
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais that could work, I haven't tested it but I don't see why it wouldn't. I think it'd be prudent to add some documentation somewhere for `sdImage` to indicate that this needs to be done. Would you agree? I can't see a particularly visible spot for this though, since there's no "main" `sdImage.enable` to put caveats.

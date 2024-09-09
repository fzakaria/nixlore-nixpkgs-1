From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.22.1 -> 1.22.2
Date: Mon, 09 Sep 2024 14:04:34 +0000
Message-ID: <339891.c2338220363@nixpkgs.nixlore.dev>
In-Reply-To: <339891@nixpkgs.nixlore.dev>
References: <339891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339891#issuecomment-2338220363
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 nope, it's the expected tag. What's weird is that I'm only getting the hashes in this PR on Darwin, but get different ones on Linux. Sadly I don't have multiple Darwin devices to test this, so I'll switch this PR to use the ones from Linux as Darwin is considered secondary for nixpkgs and I can investigate Darwin later (hopefully it's just something with my device, but that'd be weird cause then my device wouldn't be creating something reproducible)

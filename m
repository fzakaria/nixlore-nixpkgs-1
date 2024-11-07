From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: only rewrite old SDK paths
Date: Thu, 07 Nov 2024 13:44:52 +0000
Message-ID: <353383.c2462278332@nixpkgs.nixlore.dev>
In-Reply-To: <353383@nixpkgs.nixlore.dev>
References: <353383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353383#issuecomment-2462278332
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `zig.x86_64-darwin` [has been removed](https://hydra.nixos.org/job/nixpkgs/staging-next/zig.x86_64-darwin) from the latest staging-next eval jobset.  I'm still learning how jobs are built on the staging -> staging-next -> trunk pipeline so I may be misinterpreting, but I wanted to make sure this removal was intentional?

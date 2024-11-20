From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] github-runner: 2.320.0 -> 2.321.0
Date: Wed, 20 Nov 2024 20:41:16 +0000
Message-ID: <357402.c2489504165@nixpkgs.nixlore.dev>
In-Reply-To: <357402@nixpkgs.nixlore.dev>
References: <357402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357402#issuecomment-2489504165
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kfollesdal cherrypick check fails because `deps.nix` is in a different place in this branch. The same reason why automatic cherrypick failed here.

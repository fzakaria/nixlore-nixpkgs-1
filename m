From: "alexanderheldt" <alexanderheldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: Add `sourceRoot`
Date: Fri, 04 Oct 2024 15:28:43 +0000
Message-ID: <346148.c2393962497@nixpkgs.nixlore.dev>
In-Reply-To: <346148@nixpkgs.nixlore.dev>
References: <346148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346148#issuecomment-2393962497
X-GitHub-Login: alexanderheldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we set sourceRoot instead?
> 
> https://github.com/NixOS/nixpkgs/blob/066ee14086ae885ae29d28f77f0382fd7fbef0f9/pkgs/stdenv/generic/setup.sh#L1293

Yes, that seems like the nicer way to handle this. I force-pushed the change and updated the PR header + description.
I did the same manual tests to verify that the package builds.

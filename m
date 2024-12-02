From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport release-24.05] bpftrace: 0.20.4 -> 0.21.2
Date: Mon, 02 Dec 2024 07:06:55 +0000
Message-ID: <328438.c2510734071@nixpkgs.nixlore.dev>
In-Reply-To: <328438@nixpkgs.nixlore.dev>
References: <328438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328438#issuecomment-2510734071
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and I don't know how to do that with the various nixos automatons

I think the canonical way to do this would be to cherry-pick all commits in `git log <the file>` that you need.

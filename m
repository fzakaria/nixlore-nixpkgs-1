From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: don't propagate bin output
Date: Sun, 28 Jul 2024 08:47:40 +0000
Message-ID: <328804.c2254398599@nixpkgs.nixlore.dev>
In-Reply-To: <328804@nixpkgs.nixlore.dev>
References: <328804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328804#issuecomment-2254398599
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That causes its own problems, see https://github.com/NixOS/nixpkgs/pull/214895.

But there's no overlap really between wayland and wayland-scanner, so the best thing to do is probably to have it as a completely separate package: https://github.com/NixOS/nixpkgs/pull/214906

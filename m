From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Sat, 24 May 2025 08:14:59 +0000
Message-ID: <392804.r2866224412@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#pullrequestreview-2866224412
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing with eval warnings:

See https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/15225066307/job/42826035183

You should build at least these tests.

```
nixosTests.gnome nixosTests.gnome-flashback nixosTests.gnome-xorg nixosTests.nixos-generate-config
```

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-{rebuild; install}: rework logic; use `system.nix`
Date: Tue, 06 May 2025 21:01:10 +0000
Message-ID: <389487.c2855966543@nixpkgs.nixlore.dev>
In-Reply-To: <389487@nixpkgs.nixlore.dev>
References: <389487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389487#issuecomment-2855966543
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably too late for 25.05, but can we get things going so this PR can get into the next release?
I think that given the breaking nature of this change it needs a release note. Also the `system.nix` file should also be mentioned by NixOS manual. An example for how to pin NixOS instead of using a channel would be good too.

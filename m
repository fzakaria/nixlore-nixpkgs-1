From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.8.1 -> 1.9.0
Date: Thu, 29 Feb 2024 00:29:27 +0000
Message-ID: <287805.c1970162579@nixpkgs.nixlore.dev>
In-Reply-To: <287805@nixpkgs.nixlore.dev>
References: <287805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287805#issuecomment-1970162579
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running with sway on this PR for some days and it works fine. The only concern to me is that we are accepting parameter `wlroots_0_17`, which causes downstream overriding to be confusingly `.override { wlroots_0_17 = pkgs.wl_roots_0_16; /* or whatever */ }`. But I don't think it's fixable for by-name packages currently. Merging as-is is fine to me.

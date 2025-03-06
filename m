From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{,-mono}: 4.3-stable -> 4.4-stable
Date: Thu, 06 Mar 2025 15:21:34 +0000
Message-ID: <387031.c2704159780@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031#issuecomment-2704159780
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried some test projects on the release player that pixelorama uses, and they seem fine, so I don't think there's a fundamental problem with our build of 4.4.

Some thoughts:

- we should probably package 4.3 for the projects that use them
- we should really be building the export templates (player binary) rather than pulling binary blobs, especially where it's used in nixpkgs (we can provide the binary one separately)

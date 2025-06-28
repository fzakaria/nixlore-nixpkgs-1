From: "mkaramuk" <mkaramuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Duplicate icon in plasma with URL Handler tag if .local/share/plasma-systemmonitor/overview.page exists.
Date: Sat, 28 Jun 2025 21:50:04 +0000
Message-ID: <391341.c3016079532@nixpkgs.nixlore.dev>
In-Reply-To: <391341@nixpkgs.nixlore.dev>
References: <391341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391341#issuecomment-3016079532
X-GitHub-Login: mkaramuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nelind3 I was messing with this issue today. Finally according to your explanation, I've used user-level menu items via kmenu editor and removed wmclass field from url handler and it worked. I am newbie to nix ecosystem so I wonder where should I supposed to place the code that you've shared?

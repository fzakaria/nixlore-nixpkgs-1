From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: unbreak
Date: Wed, 22 Nov 2023 15:25:57 +0000
Message-ID: <269211.c1822983557@nixpkgs.nixlore.dev>
In-Reply-To: <269211@nixpkgs.nixlore.dev>
References: <269211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269211#issuecomment-1822983557
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that https://github.com/ddterm/gnome-shell-extension-ddterm/commit/0a263a15a6ac82274ebf3e4f6b98e7b226e8188a is the commit that broke it, are you sure this is the best way to fix this?

I am just tempted to simply apply a revert of that commit as a patch for now, and then maybe communicate with upstream for a better solution. CC @jtojnar 

(Btw apologies for the breakage, I didn't properly test the last update before the merge, at least two more extensions need fixups too)

From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] coqPackages.mathcomp-analysis: 0.6.6 -> 1.0.0
Date: Fri, 09 Feb 2024 12:41:26 +0000
Message-ID: <285276.c1935861646@nixpkgs.nixlore.dev>
In-Reply-To: <285276@nixpkgs.nixlore.dev>
References: <285276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285276#issuecomment-1935861646
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sertel those tow commits https://github.com/proux01/nixpkgs/commits/update_analysis/ seem to work (successfully tested on https://github.com/coq-community/coq-nix-toolbox/pull/200 ), feel free to cherry pick them here

Sorry about that, we thought with @CohenCyril that it would be easy to add the new release of analysis, but apparently the reverse dependency infotheo made it more complicated (with a new dependency to mathcomp-algebra in its last version), also maybe another takeaway: sometimes lower bounds might seem suboptimal but they may be there for some reason and it's better not to touch them and only update upper bounds.

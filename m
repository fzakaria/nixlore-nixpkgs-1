From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.desktop-notifier: 6.0.0 -> 6.1.0
Date: Sat, 12 Apr 2025 06:38:48 +0000
Message-ID: <396758.c2798675800@nixpkgs.nixlore.dev>
In-Reply-To: <396758@nixpkgs.nixlore.dev>
References: <396758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396758#issuecomment-2798675800
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the CI is right, this PR causes many thousand rebuilds.  Such PRs are _generally_ not suitable for direct merge to master or staging-next (exceptions exist).  More details on stuff around this are (hopefully well) described in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging

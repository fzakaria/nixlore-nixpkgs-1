From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.11.3 -> 1.11.4
Date: Mon, 24 Feb 2025 14:10:14 +0000
Message-ID: <384745.r2637221315@nixpkgs.nixlore.dev>
In-Reply-To: <384745@nixpkgs.nixlore.dev>
References: <384745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384745#pullrequestreview-2637221315
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see some improvements in the upstream unit files, namely CapabilityBoundingSet and AmbientCapabilities, we should copy these.

Edit: oh I forgot we were already using the upstream unit files.

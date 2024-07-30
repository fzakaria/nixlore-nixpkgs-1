From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.111.0 -> 1.112.0
Date: Tue, 30 Jul 2024 22:23:47 +0000
Message-ID: <331168.c2259307231@nixpkgs.nixlore.dev>
In-Reply-To: <331168@nixpkgs.nixlore.dev>
References: <331168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331168#issuecomment-2259307231
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is a security tag warranted here? As far as I can tell the security fix for CVE-2024-41671 is a twisted update (i.e. a 3rdparty dependency) which we've unvendored already:

> This security release is to update our locked dependency on Twisted to 24.7.0rc1, which includes a security fix for CVE-2024-41671 / GHSA-c8m8-j448-xjx7: Disordered HTTP pipeline response in twisted.web, again.

Anyways, gotta go to bed now, can test it tomorrow.

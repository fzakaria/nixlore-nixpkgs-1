From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchWithRocm: fix build
Date: Sat, 30 Mar 2024 08:15:21 +0000
Message-ID: <298609.c2027965882@nixpkgs.nixlore.dev>
In-Reply-To: <298609@nixpkgs.nixlore.dev>
References: <298609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298609#issuecomment-2027965882
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we split this into 2 PRs? One for pytorch and one for deprecated packages. I don't see why they should be in the same one.

If you do that we can merge both quickly 😊 or if you can give a compelling reason

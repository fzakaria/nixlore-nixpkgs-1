From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.kmonad: mark as broken on darwin
Date: Fri, 03 May 2024 05:40:46 +0000
Message-ID: <305823.c2092342170@nixpkgs.nixlore.dev>
In-Reply-To: <305823@nixpkgs.nixlore.dev>
References: <305823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305823#issuecomment-2092342170
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann since I don't really have a way to test this, the sanest solution seems to be to just mark the package as broken on darwin for now.

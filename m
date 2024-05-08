From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ddcci-driver: fix build with Linux >= 6.8
Date: Wed, 08 May 2024 16:50:43 +0000
Message-ID: <309948.c2101003866@nixpkgs.nixlore.dev>
In-Reply-To: <309948@nixpkgs.nixlore.dev>
References: <309948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309948#issuecomment-2101003866
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, but long story short, the regression *does* occur :/ I'm pretty disappointed upstream didn't fix this before merging. Oh well, guess we'll just follow upstream and use the workaround until they fix it upstream.

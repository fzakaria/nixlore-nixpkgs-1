From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: jacekpoz -> poz, detail updates
Date: Mon, 10 Mar 2025 11:36:27 +0000
Message-ID: <388580.c2710288424@nixpkgs.nixlore.dev>
In-Reply-To: <388580@nixpkgs.nixlore.dev>
References: <388580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388580#issuecomment-2710288424
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @imnotpoz can you please split into two commits, one for maintainers, one for libbass

Not sure if we have any prior art here, but doesn't splitting result in having a commit that fails in eval? IMHO that is not very optimal for cherry picks, bisect and backports.
I see the idea for splitting but not sure if it's a good idea for updates like that here

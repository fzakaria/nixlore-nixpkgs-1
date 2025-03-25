From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2025.2 -> 2025.8
Date: Tue, 25 Mar 2025 21:29:13 +0000
Message-ID: <390126.c2752590491@nixpkgs.nixlore.dev>
In-Reply-To: <390126@nixpkgs.nixlore.dev>
References: <390126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390126#issuecomment-2752590491
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao what is your opinion on merging this? The segmentation fault is an issue in Halloy, not the package, and it doesn't really affect the functionality of the application.

It's still a bad practice to ship a known broken package (I know the break is subtle and does not directly affect daily use). Now that upstream is aware of the issue let's see if we can wait for the next release where this is fixed.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: 6.1 -> 6.6
Date: Tue, 27 Feb 2024 14:09:07 +0000
Message-ID: <285845.c1966635837@nixpkgs.nixlore.dev>
In-Reply-To: <285845@nixpkgs.nixlore.dev>
References: <285845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285845#issuecomment-1966635837
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke somewhere between 6.3.12 and 6.4.0. The real issue is that we don't test the latest kernels incrementally.

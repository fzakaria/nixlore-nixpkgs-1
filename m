From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Sun, 17 Nov 2024 20:47:09 +0000
Message-ID: <355753.c2481545621@nixpkgs.nixlore.dev>
In-Reply-To: <355753@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#issuecomment-2481545621
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean it makes sense that it changed.  It's the `dotnet-sdk` change from 6 -> 8 where it broke.  I just wish I knew why my run didn't catch it.  :thinking: 

It probably does have something to do with local vs. ofborg eval.

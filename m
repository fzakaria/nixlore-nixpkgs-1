From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.dnsperf`
Date: Fri, 03 Jan 2025 10:43:52 +0000
Message-ID: <370498.c2569027563@nixpkgs.nixlore.dev>
In-Reply-To: <370498@nixpkgs.nixlore.dev>
References: <370498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370498#issuecomment-2569027563
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> b) patch the source to fix the return type?

The source does use the correct return type in another ifdef, so the proper fix would be to activate that.

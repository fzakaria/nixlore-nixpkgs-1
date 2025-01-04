From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.dnsperf`
Date: Sat, 04 Jan 2025 13:08:06 +0000
Message-ID: <370498.c2571283542@nixpkgs.nixlore.dev>
In-Reply-To: <370498@nixpkgs.nixlore.dev>
References: <370498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370498#issuecomment-2571283542
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you can do a conditional patch. Usually we try to avoid these.

Better would be to undefine _GNU_SOURCE if isMusl, I think.

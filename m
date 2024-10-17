From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 External Display Hard Lockup
Date: Thu, 17 Oct 2024 05:32:24 +0000
Message-ID: <348953.c2418538178@nixpkgs.nixlore.dev>
In-Reply-To: <348953@nixpkgs.nixlore.dev>
References: <348953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348953#issuecomment-2418538178
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered the actual cause of the bug here. I was using the kzones plugin. After turning it off, I no longer experienced this behavior.

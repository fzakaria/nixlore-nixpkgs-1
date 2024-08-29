From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: various fixes
Date: Thu, 29 Aug 2024 20:33:33 +0000
Message-ID: <337289.c2318923632@nixpkgs.nixlore.dev>
In-Reply-To: <337289@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289#issuecomment-2318923632
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this because of the option used but not defined error, would've preferred if it had a nicer message (like such breaking changes often do), something like "blah-blah, nvidia opensourced driver, for newer cards <the condition of 'newer'>, you'd want to set this new mandatory option to true" instead of (as it also sometimes happens) searching the nixos github for the context - could've prevented a couple of issues already created for this

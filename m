From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [release-24.05] Mass pings be gone
Date: Mon, 14 Oct 2024 23:28:07 +0000
Message-ID: <348642.c2412515640@nixpkgs.nixlore.dev>
In-Reply-To: <348642@nixpkgs.nixlore.dev>
References: <348642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348642#issuecomment-2412515640
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-pick check can be ignored because it pretty much just fails because https://github.com/NixOS/nixpkgs/pull/347610/commits/b01ca00aed65e4da1b79609cc55f74e731bab90d had to be manually backported, since it moves the CODEOWNERS file, which differs between master and release-24.05

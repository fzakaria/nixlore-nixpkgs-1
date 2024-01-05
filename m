From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morgen: 3.0.1 -> 3.1.6
Date: Fri, 05 Jan 2024 17:23:04 +0000
Message-ID: <274212.c1879016450@nixpkgs.nixlore.dev>
In-Reply-To: <274212@nixpkgs.nixlore.dev>
References: <274212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274212#issuecomment-1879016450
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdehollander great! Not so great, that I was just about to push the version with the web archive workaround... but oh well. What's one more time editing these commits at this point.
So, with the latest push:
- Fixed the commit naming convetion pointed out by @Janik-Haag
- Fixed the update script (to handle the new amd64 extension and make it less fragile.
- Upraded morgen to version 3.1.6 

Tested the package and update script, so I hope everything's fine.

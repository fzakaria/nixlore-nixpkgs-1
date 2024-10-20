From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk: 1.3.0 -> 1.3.1
Date: Sun, 20 Oct 2024 19:29:35 +0000
Message-ID: <349891.c2425187807@nixpkgs.nixlore.dev>
In-Reply-To: <349891@nixpkgs.nixlore.dev>
References: <349891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349891#issuecomment-2425187807
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try building current on darwin and see the original errors I ran into during the update. So it does look like this only works on x86 linux atm. Going to mark darwin badPlatforms for this update and handle darwin support separately.

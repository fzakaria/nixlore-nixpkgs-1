From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openconnect: 401 unauthorized connecting to updated cisco server
Date: Sat, 21 Jun 2025 14:11:59 +0000
Message-ID: <392852.c2993602846@nixpkgs.nixlore.dev>
In-Reply-To: <392852@nixpkgs.nixlore.dev>
References: <392852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392852#issuecomment-2993602846
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a lot of time troubleshooting openconnect. The overlay above fixes the 401 for me, thanks for your temporary solution. In my opinion, `openconnect` needs a patch as soon as possible to allow users to connect to AnyConnect VPNs.

From: "amatacchieri" <amatacchieri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inetutils ping concurrent usage gives DUP! errors
Date: Thu, 14 Aug 2025 16:27:38 +0000
Message-ID: <331182.c3189077114@nixpkgs.nixlore.dev>
In-Reply-To: <331182@nixpkgs.nixlore.dev>
References: <331182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331182#issuecomment-3189077114
X-GitHub-Login: amatacchieri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After weeks of debugging routers, switches and devices, I've just figured out I'm impacted as well, it happens as soon I start to use the ping command after switching the home-manager switch on OSX latest nix/os. Default OS pings is just fine

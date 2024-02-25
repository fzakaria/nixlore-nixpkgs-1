From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: add systemd files
Date: Sun, 25 Feb 2024 14:20:10 +0000
Message-ID: <291353.c1962955997@nixpkgs.nixlore.dev>
In-Reply-To: <291353@nixpkgs.nixlore.dev>
References: <291353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291353#issuecomment-1962955997
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NobbZ The benefit of trying to use uptream is that you get upstream knowledge about how things should work.
For example the setting Nice = 19. I'm sure that upstream tested this and in their experience it's the best to set.
We could just copy what they do in nix, but we then loose the benefit of any updates that they do later on to the service.

Personally I just want a service, I was just planning on copying the restic service and testing it works. Since you are the maintainer, if you prefer to close this PR and just have a copy as is of restic (tested of course). That works for me too.

let me know what you like best, happy to go both ways.

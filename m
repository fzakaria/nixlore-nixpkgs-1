From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox, thunderbird: disable wrapped derivations for Darwin
Date: Mon, 27 Jan 2025 20:56:19 +0000
Message-ID: <376849.c2616874832@nixpkgs.nixlore.dev>
In-Reply-To: <376849@nixpkgs.nixlore.dev>
References: <376849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376849#issuecomment-2616874832
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if `throw`ing here is a good idea since it will probably make the build fail. Perhaps just keeping `badPlatforms` for now is the best?

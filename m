From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mesa-nvk
Date: Fri, 01 Mar 2024 13:13:53 +0000
Message-ID: <280326.c1973176640@nixpkgs.nixlore.dev>
In-Reply-To: <280326@nixpkgs.nixlore.dev>
References: <280326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280326#issuecomment-1973176640
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cronyakatsuki its there automatically on the unstable channel I guess

I'm on the unstable channel, but it doesn't get installed with mesa 24.0.1 so nouveau complains firmware unavailable like in the screenshot you provided before.

Using flake with this commit used for nixos-unstable = 9099616b93301d5cf84274b184a3a5ec69e94e08

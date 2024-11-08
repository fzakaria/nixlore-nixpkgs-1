From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: use default MacOS SDK
Date: Fri, 08 Nov 2024 23:36:22 +0000
Message-ID: <354631.c2465902269@nixpkgs.nixlore.dev>
In-Reply-To: <354631@nixpkgs.nixlore.dev>
References: <354631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354631#issuecomment-2465902269
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default SDK on x86_64-darwin being `apple-sdk_10_12`, would these lines then be needed again?

https://github.com/NixOS/nixpkgs/blob/d7f8e5b19dd85235d765713934dad80a37fc6fb4/pkgs/by-name/au/audacity/package.nix#L84-L89

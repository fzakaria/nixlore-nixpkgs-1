From: "Seikm" <Seikm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli and swagger-cli (nodejs: noBrokenSymlinks)
Date: Sun, 09 Feb 2025 19:35:26 +0000
Message-ID: <380227.c2646553165@nixpkgs.nixlore.dev>
In-Reply-To: <380227@nixpkgs.nixlore.dev>
References: <380227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380227#issuecomment-2646553165
X-GitHub-Login: Seikm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sweet-folders GTK theme suffers from this. @D3vil0p3r 
fixed with a `dontCheckForBrokenSymlinks = true` override

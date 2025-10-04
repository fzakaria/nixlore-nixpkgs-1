From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Sat, 04 Oct 2025 19:53:43 +0000
Message-ID: <310373.c3368504168@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-3368504168
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems like something that `fetchFromGitHub` or rather even a fetcher upstream of it should handle. We should not be adding such hacks to every single package in nixpkgs.

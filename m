From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.31.0 -> 1.32.2
Date: Wed, 29 May 2024 11:56:50 +0000
Message-ID: <313092.c2137233647@nixpkgs.nixlore.dev>
In-Reply-To: <313092@nixpkgs.nixlore.dev>
References: <313092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313092#issuecomment-2137233647
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, please continue to skip that test and avoid `leaveDotGit`. Thanks

Also the patch can probably be dropped now in favor of `checkFlags = [ "--skip=Something|SomethingElse" ];`

From: "schradert" <schradert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gauntlet
Date: Sat, 04 Jan 2025 09:55:39 +0000
Message-ID: <364534.c2571057146@nixpkgs.nixlore.dev>
In-Reply-To: <364534@nixpkgs.nixlore.dev>
References: <364534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364534#issuecomment-2571057146
X-GitHub-Login: schradert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad it worked! It seemed quite bulky to me as well, but I have hardware that makes it take not even close to that long to build, so I brushed it off. I didn't notice much difference in speed between my original buildRustPackage implementation and the current one with crane when building with no cache. Maybe when I start the PR someone else will have suggestions on how to speed the build up.

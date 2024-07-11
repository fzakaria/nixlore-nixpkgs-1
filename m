From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Thu, 11 Jul 2024 18:26:09 +0000
Message-ID: <326345.c2223615125@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2223615125
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool - it would cause mass rebuilds, but naively I'd just edit `make-nuget-deps` to do that manual unzip-and-rezip dance to strip out the nondeterministic signature files. I'll give that a go and see what it looks like.

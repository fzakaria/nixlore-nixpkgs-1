From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lttng: init at 2.13.11
Date: Thu, 08 Feb 2024 07:19:32 +0000
Message-ID: <285390.c1933487486@nixpkgs.nixlore.dev>
In-Reply-To: <285390@nixpkgs.nixlore.dev>
References: <285390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285390#issuecomment-1933487486
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why is putting a build input in nativeBuildInputs "polluting" it? Using those variables seem more complicated to me. Or am I missing something?
> 
> Nix treats `nativeBuildInputs` specially for cross-compilation, but in this case, cross-compilation is accounted for explicitly. Using the variables ensures that the platform setup isn't messed with further. It also allows regular Python to be added in the future if it is ever needed.

Put that in a code comment maybe?

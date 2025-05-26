From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zsh` depends on deprecated `pcre`
Date: Mon, 26 May 2025 09:37:17 +0000
Message-ID: <411056.c2909072958@nixpkgs.nixlore.dev>
In-Reply-To: <411056@nixpkgs.nixlore.dev>
References: <411056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411056#issuecomment-2909072958
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! It seems to only be included in the "test" release. It might make sense to cherry-pick those commits or update to the test release if the full release does not become available soon. I'd really love for EOL pcre to be gone...

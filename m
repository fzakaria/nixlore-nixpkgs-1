From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 02 Feb 2024 13:41:10 +0000
Message-ID: <278454.c1923829184@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1923829184
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the question is, whether the upstream would consider allowing overrides, like `os.getenv("SOME_VAR", "actual_default")`, that we could rely on. I think this is a matter of talking to the upstream, whether they can accomodate our use case, especially since it is not very intrusive.

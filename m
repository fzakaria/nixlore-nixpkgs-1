From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 23 May 2025 16:12:42 +0000
Message-ID: <408414.c2904990029@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-2904990029
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you aware of precendent or patterns elsewhere in nixpkgs for packaging multiple forks of the same tool?

I'm not. And I think you're right it could get messy, I suggest leaving that for now - seems like it wouldn't be a breaking change if we were to move to `mapAttrs` so it is possible to do in the future if required.

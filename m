From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: use buildDotnetModule
Date: Mon, 09 Jun 2025 19:58:41 +0000
Message-ID: <413997.c2956867605@nixpkgs.nixlore.dev>
In-Reply-To: <413997@nixpkgs.nixlore.dev>
References: <413997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413997#issuecomment-2956867605
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I've been investigating further, due to renode's mono-first nature and its multi-component structure, I think we should stick with the `mono` based build. It will add less complexity, given that `buildDotnetModule` doesn't seem to work very well with the project, what do you think?

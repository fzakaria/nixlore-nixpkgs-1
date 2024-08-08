From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-cli: fix shell completions
Date: Thu, 08 Aug 2024 03:31:58 +0000
Message-ID: <330976.c2274884935@nixpkgs.nixlore.dev>
In-Reply-To: <330976@nixpkgs.nixlore.dev>
References: <330976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330976#issuecomment-2274884935
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split that into 3 commits.

> * Installed shell completions using the `installShellCompletion` nixpkgs helper.
> 
> * Reformatted file using nixfmt-rfc-style
> 
> * Got rid of `with lib` inside `meta`

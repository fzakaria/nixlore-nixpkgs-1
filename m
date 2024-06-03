From: "IlyaNiklyaev" <IlyaNiklyaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: don't use system rm and mktemp
Date: Mon, 03 Jun 2024 08:09:35 +0000
Message-ID: <310195.c2144544278@nixpkgs.nixlore.dev>
In-Reply-To: <310195@nixpkgs.nixlore.dev>
References: <310195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310195#issuecomment-2144544278
X-GitHub-Login: IlyaNiklyaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cormacrelf yep, that's unfortunate, I'll try to address that. Anyway, in which cases we can't rely on coreutils and have to use native tools?  We must eliminate using of native tools as we can, don't we? Maybe we should drop the `nativeTools` flag?
The PR you mentioned has it's own issue, as I can see https://github.com/NixOS/nixpkgs/pull/316700/files#r1623952918

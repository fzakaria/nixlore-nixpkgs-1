From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix issue with DEV=true
Date: Tue, 05 Aug 2025 10:34:30 +0000
Message-ID: <422177.c3154645777@nixpkgs.nixlore.dev>
In-Reply-To: <422177@nixpkgs.nixlore.dev>
References: <422177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422177#issuecomment-3154645777
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I see an issue for this here: [anthropics/claude-code#2059](https://github.com/anthropics/claude-code/issues/2059)
> 
> Curious why this is set in the first place. What is setting `DEV` to some non-falsy value in the first place?

As I understand it - nothing. But claude-code breaks if you just *happen* to have `DEV` set for any other reason.

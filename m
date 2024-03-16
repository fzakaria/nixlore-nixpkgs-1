From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrutiny: 0.7.3 -> 0.8.0
Date: Sat, 16 Mar 2024 19:42:53 +0000
Message-ID: <295813.c2002103390@nixpkgs.nixlore.dev>
In-Reply-To: <295813@nixpkgs.nixlore.dev>
References: <295813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295813#issuecomment-2002103390
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests seem to run fine locally, are they flaky?
> 
> Also, perhaps we should set `passthru.updateScript` explicitly, so the bot can pick up future changes.

I've not found them flaky so far, but the latest change might improve this.

I'll address the update script in another PR?

From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: Add pgsql, sqlite, json, and srs support
Date: Sat, 23 Mar 2024 13:14:45 +0000
Message-ID: <294472.r1956378719@nixpkgs.nixlore.dev>
In-Reply-To: <294472@nixpkgs.nixlore.dev>
References: <294472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294472#pullrequestreview-1956378719
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> On the basis I've seen them review other exim changes, is there any chance @LeSuisse can look this over?

Well, my past reviews have been security driven.

That's being said the changes look sensible, exim builds with all the new options enabled and they are all off by default. It's low risk so let's merge

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>

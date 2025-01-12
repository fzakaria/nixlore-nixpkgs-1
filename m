From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: 6.4.0 -> 6.4.1
Date: Sun, 12 Jan 2025 19:06:38 +0000
Message-ID: <372724.c2585882065@nixpkgs.nixlore.dev>
In-Reply-To: <372724@nixpkgs.nixlore.dev>
References: <372724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372724#issuecomment-2585882065
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure about that? Looking at their past advisories they seem to always only mention the officially supported branch?

The cherry-picked patch on 6.3.1 applies almost cleanly and I'm not seeing a change regarding the logging in the 6.4.0 changelog that could explain the issue is only present in the 6.4.x release.

https://gist.github.com/LeSuisse/f7ca44e2c0d0ba89c5530da5703be218

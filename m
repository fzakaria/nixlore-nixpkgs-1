From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-server-fetch: init at 2025.3.28
Date: Tue, 08 Apr 2025 23:38:42 +0000
Message-ID: <397217.c2787871473@nixpkgs.nixlore.dev>
In-Reply-To: <397217@nixpkgs.nixlore.dev>
References: <397217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397217#issuecomment-2787871473
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting, that runs correctly. I'm not too familiar with nixpkgs-review but the issue was when I ran the following on arch linux

Ah interesting, this is new territory for me as well. It seems like the nixpkgs-review shell may not be working reliably for python packages in general. I just found some other python PRs to test in that shell and and they all end up with dependency loading errors. It seems like a bunch of custom values are set in that shell environment that might be interfereing with python library loading.

I also pushed up a little passthru.test to this PR just to check that the package is loading correctly in a clean room environment.

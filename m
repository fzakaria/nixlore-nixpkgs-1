From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] python312Packages.celery: disable flaky test
Date: Sun, 10 Nov 2024 19:05:35 +0000
Message-ID: <354728.c2466848927@nixpkgs.nixlore.dev>
In-Reply-To: <354728@nixpkgs.nixlore.dev>
References: <354728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354728#issuecomment-2466848927
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build paperless-ngx
> 
> I can build it locally. But there's nothing obvious in the diff.

I can confirm that the PR builds paperless-ngx locally successfully (I haven't tried whether the imap-tools dependency actually does anything useful, though).

I'm wondering where I should be looking for the error that was mentioned by the nixpkgs-review comment ...

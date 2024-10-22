From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] ente-auth: init at 4.0.2
Date: Tue, 22 Oct 2024 10:23:56 +0000
Message-ID: <350413.c2428895003@nixpkgs.nixlore.dev>
In-Reply-To: <350413@nixpkgs.nixlore.dev>
References: <350413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350413#issuecomment-2428895003
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We would also need to backport #336650

And that depends on https://github.com/NixOS/nixpkgs/pull/212328

I'm not sure how stable those are, but I'd rather not backport those big PRs. This package can wait for 24.11 IMO

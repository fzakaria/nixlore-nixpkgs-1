From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Mon, 09 Sep 2024 06:53:57 +0000
Message-ID: <334557.c2337274317@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2337274317
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so the jobs of the restic module should probably also be Type=simple?

I think so. I have noticed that there are a few more cases where `oneshot` is used, even though `Type=simple` works just as well. 

I think there might be a misconception that `Type=simple` is for services that run indefinitely and `Type=oneshot` is for programs that will run and exit at some point. At least I know that I used to have this misconception at some point.

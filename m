From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restinio: fix cross compilation
Date: Thu, 26 Dec 2024 16:47:37 +0000
Message-ID: <368300.c2562945027@nixpkgs.nixlore.dev>
In-Reply-To: <368300@nixpkgs.nixlore.dev>
References: <368300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368300#issuecomment-2562945027
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> ```
I thought that `doCheck` would be force-overwritten anyways if that condition evaluates to `false`. :thinking:

> I think the correct approach here is to skip building the test suite when cross-compiling entirely...

I disagree. Building the tests is a good test in and of itself.

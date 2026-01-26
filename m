From: "emanueljg" <emanueljg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 26 Jan 2026 10:58:11 +0000
Message-ID: <419255.c3798991627@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3798991627
X-GitHub-Login: emanueljg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Squawkykaka 
> What is the status on this? there is a deno package that needs to be made in order for invidious to start working again, and this pr is needed for that work to start

If you are talking about invidious-companion, that has already been covered in the previous superseded PR.
aMOPel graciously provided a working derivation [here](https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2936185594). Obviously this drv is based on a no longer relevant rev so it goes without saying that it's unfit for nixpkgs, but you could just pull it in ad-hoc into your configuration for your invidious service.

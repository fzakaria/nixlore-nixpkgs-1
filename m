From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autosuspend: 7.2.0 -> 8.0.0
Date: Thu, 10 Jul 2025 09:30:27 +0000
Message-ID: <419397.r3004749810@nixpkgs.nixlore.dev>
In-Reply-To: <419397@nixpkgs.nixlore.dev>
References: <419397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419397#pullrequestreview-3004749810
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed dependencies:

> Code Refactoring
>
>    deps: remove pytz, require tzdata ([af7ea3a](https://github.com/languitar/autosuspend/commit/af7ea3a400425933fd44ec691b9b7f812055fd71))
>
> BREAKING CHANGES
>
>    deps: new optional dependency tzdata when doing log parsing

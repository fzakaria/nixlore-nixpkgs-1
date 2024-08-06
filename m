From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: 0.41.1 -> 0.42.0
Date: Tue, 06 Aug 2024 18:25:06 +0000
Message-ID: <331906.c2271890379@nixpkgs.nixlore.dev>
In-Reply-To: <331906@nixpkgs.nixlore.dev>
References: <331906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331906#issuecomment-2271890379
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there no backport?

`24.05` is still on `0.40.5` because both `0.41.0` and `0.41.1` had minor breaking changes.

I personally would argue the security fixes `0.42.0` aren't of particular severity considering `grafana-agent` usually runs in somewhat trusted environments, if you take a closer look what they actually fix.

But I suppose we could ignore the breaking changes and backport is anyway.

@tamara-schmitz can you comment on why you would like to see a backport of this? Just so we are on the same page. Thanks.

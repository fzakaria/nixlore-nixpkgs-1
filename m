From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/noneGraphicalOverlay: rename from noXlibs to reduce confusion
Date: Sat, 14 Sep 2024 23:02:32 +0000
Message-ID: <341909.r2305250836@nixpkgs.nixlore.dev>
In-Reply-To: <341909@nixpkgs.nixlore.dev>
References: <341909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341909#pullrequestreview-2305250836
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, this is definitely a good change, but I personally think the new name doesn't roll off the tongue.

Some alternative proposals for option names:
- `environment.disableGraphicsSupport`
- `environment.disableGraphicsPackages`
- `environment.noGraphicsPackages`

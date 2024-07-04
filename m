From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] home-assistant: 2024.6.4 -> 2024.7.0
Date: Thu, 04 Jul 2024 03:45:09 +0000
Message-ID: <324398.c2208068301@nixpkgs.nixlore.dev>
In-Reply-To: <324398@nixpkgs.nixlore.dev>
References: <324398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324398#issuecomment-2208068301
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1 This PR would usually go to master because it's not an actual mass rebuild—the number of rebuilds is inflated by Home Assistant tests. But since a lot of Python updates were made recently that are currently only in staging-next, it makes more sense to base on that until staging-next is merged into master.

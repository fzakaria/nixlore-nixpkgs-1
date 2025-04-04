From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `lib.attrsets.collect'`
Date: Fri, 04 Apr 2025 13:30:56 +0000
Message-ID: <342330.r2743015160@nixpkgs.nixlore.dev>
In-Reply-To: <342330@nixpkgs.nixlore.dev>
References: <342330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342330#pullrequestreview-2743015160
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think #237776 shouldn't block this. Since it only adds `path` as argument to the `collect` function.
`collect'` isn't a great name. Maybe we should name it `collectAttrs` or `collectPath` similar to `mapAttrs` and `filterAttrs`.

I like moving forward with this unless we have a clear collision with #237776 .

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>

From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: init at 0.5.0
Date: Thu, 25 Jan 2024 18:45:32 +0000
Message-ID: <277116.r1844413901@nixpkgs.nixlore.dev>
In-Reply-To: <277116@nixpkgs.nixlore.dev>
References: <277116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277116#pullrequestreview-1844413901
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If in some future PR (e.g. a simple version dump), ofborg is able to at least start a darwin build and then fails, instead of being queued all day, a `meta.broken` or `meta.platforms` should be added.

And just to make that clear: I don't like darwin and I'd rather like to lower the platform tier again or make it opt-in or whatever.

LGTM otherwise.
And thanks again @drupol for taking over :)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>

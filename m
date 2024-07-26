From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Fri, 26 Jul 2024 15:59:59 +0000
Message-ID: <324248.r2202202979@nixpkgs.nixlore.dev>
In-Reply-To: <324248@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#pullrequestreview-2202202979
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM though I haven't tested this.

The only addition I'd consider is echoing some form of warning when `versions` is an empty list so that users learn about the need to specify their own version constraints. Maybe with a helpful message about why you might want to do so.

Reviewed-by: toonn <toonn@users.noreply.github.com>

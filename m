From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Correct `enable-profiler` `linux` check
Date: Thu, 19 Sep 2024 20:44:03 +0000
Message-ID: <343059.r2316702192@nixpkgs.nixlore.dev>
In-Reply-To: <343059@nixpkgs.nixlore.dev>
References: <343059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343059#pullrequestreview-2316702192
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Will cause cross rebuilds so targetting staging

No rebuilds on non-cross, so I do prefer that it targets master.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>

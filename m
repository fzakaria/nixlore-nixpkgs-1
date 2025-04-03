From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: fix availability of libexec tools
Date: Thu, 03 Apr 2025 11:34:23 +0000
Message-ID: <395155.c2775469256@nixpkgs.nixlore.dev>
In-Reply-To: <395155@nixpkgs.nixlore.dev>
References: <395155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395155#issuecomment-2775469256
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The diff looks fine to me, and should cause any eval breakage.

Did you mean "shouldn't" here?

> Will run a local build/test

The failing tests passed now, as suspected it was somehow caused by the `rebase
to merge-base with staging` part, a fresh branch fixed the issue.

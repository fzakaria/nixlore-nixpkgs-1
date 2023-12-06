From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: remove not matching substitute
Date: Wed, 06 Dec 2023 10:22:19 +0000
Message-ID: <272391.r1767199590@nixpkgs.nixlore.dev>
In-Reply-To: <272391@nixpkgs.nixlore.dev>
References: <272391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272391#pullrequestreview-1767199590
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] `pkgs.paperless` builds on `x86_64-linux`

There should be a version of `substituteInPlace` that fails when substituting fails.

Reviewed-by: erikarvstedt <erikarvstedt@users.noreply.github.com>

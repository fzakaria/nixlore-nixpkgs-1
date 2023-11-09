From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: run patchShebangs on the configure script when it's a file
Date: Thu, 09 Nov 2023 17:15:11 +0000
Message-ID: <265738.r1723114152@nixpkgs.nixlore.dev>
In-Reply-To: <265738@nixpkgs.nixlore.dev>
References: <265738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265738#pullrequestreview-1723114152
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

You might also want to wrap it into a `if [ -z "${dontPatchConfigure:-}" ]; then` in an unlikely case when it does some harm (I can't come up with a plausible scenario though).

Reviewed-by: trofi <trofi@users.noreply.github.com>

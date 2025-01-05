From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.msgspec
Date: Sun, 05 Jan 2025 09:50:53 +0000
Message-ID: <369958.c2571567213@nixpkgs.nixlore.dev>
In-Reply-To: <369958@nixpkgs.nixlore.dev>
References: <369958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369958#issuecomment-2571567213
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question now is: how do we prevent this source hash mismatch and subsequent rebuild failures in the future? Should we suggest upstream to use something else than the current `"$Format:%d$"`? If so, what?

Similar things happened with other packages, e.g. pikepdf and ccache. You can copy a solution from there.

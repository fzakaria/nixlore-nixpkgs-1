From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNimPackage: allow overriding nim package args
Date: Sun, 10 Dec 2023 09:09:52 +0000
Message-ID: <272439.r1773995082@nixpkgs.nixlore.dev>
In-Reply-To: <272439@nixpkgs.nixlore.dev>
References: <272439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272439#pullrequestreview-1773995082
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It would be nice to override the lock file normally but lockfile implicates changes to the `attrNames` of the final arguments to `mkDerivation`. If we could find a way to make it work that would be great, but until then we need `overrideNimAttrs`.

Reviewed-by: ghost <ghost@users.noreply.github.com>

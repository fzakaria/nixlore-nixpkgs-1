From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Fri, 28 Mar 2025 15:50:24 +0000
Message-ID: <388735.c2761746844@nixpkgs.nixlore.dev>
In-Reply-To: <388735@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#issuecomment-2761746844
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Python 3.13 cut-cross-entropy is giving this error:
> RuntimeError: Dynamo is not supported on Python 3.13+

According to [this Issue on PyTorch](https://github.com/pytorch/pytorch/issues/144048), "Dynamo is supported on Python 3.13 in nightlies and will be available in the upcoming 2.6 release".

The ideal would be to have https://github.com/NixOS/nixpkgs/pull/377785 merged as it provides support for that 2.6 release.

In the meantime, would it make sense to disable support for Python 3.13 and update once PyTorch 2.6 has been merged ?

From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Wed, 31 Jul 2024 23:15:14 +0000
Message-ID: <330303.r2211281533@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#pullrequestreview-2211281533
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't think we need to bikeshed how to improve this package here. (unless you want to) The darwin fixes work fine, which was the purpose. We can always do another PR with a cleanup / refactor to something nicer.
The current code doesn't go past the necessary complexity with a few conditionals, so 👍

Reviewed-by: viraptor <viraptor@users.noreply.github.com>

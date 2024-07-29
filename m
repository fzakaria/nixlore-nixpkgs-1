From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Mon, 29 Jul 2024 05:45:53 +0000
Message-ID: <330303.r2203978435@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#pullrequestreview-2203978435
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for working on this :)

#323501 just landed, meaning this will have to be rebased on top of it.

I don't think we should have a version update in this PR, it should focus purely on the darwin support, so it doesn't block updating the package.

Refactoring code that's contributed in the same PR should not be it's own separate commit. Other refactoring of the code should ideally also go in it's own commit, as it makes it easier to review either part separately.

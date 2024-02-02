From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] gitea: prevent unauthorized access to containers from public repos if REQUIRE_SIGNIN_VIEW is set
Date: Fri, 02 Feb 2024 14:18:35 +0000
Message-ID: <285577.c1923978444@nixpkgs.nixlore.dev>
In-Reply-To: <285577@nixpkgs.nixlore.dev>
References: <285577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285577#issuecomment-1923978444
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we could ignore the go-git bump as the issue applies only when being built with the custom go-git build tag (which isn't an option with this package)

OK, in that case I agree that we're fine with skipping that one :+1:

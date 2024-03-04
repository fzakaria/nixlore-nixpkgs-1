From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: Force compilation using C++14.
Date: Mon, 04 Mar 2024 19:38:40 +0000
Message-ID: <290931.r1915193747@nixpkgs.nixlore.dev>
In-Reply-To: <290931@nixpkgs.nixlore.dev>
References: <290931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290931#pullrequestreview-1915193747
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm this patch works, and that binaries that are currently broken because they depend on libtins (such as Mathematica) function with this patch.

Reviewed-by: OmnipotentEntity <OmnipotentEntity@users.noreply.github.com>

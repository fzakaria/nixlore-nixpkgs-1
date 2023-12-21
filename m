From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.39.10 -> 1.39.11
Date: Thu, 21 Dec 2023 17:59:21 +0000
Message-ID: <275597.c1866718386@nixpkgs.nixlore.dev>
In-Reply-To: <275597@nixpkgs.nixlore.dev>
References: <275597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275597#issuecomment-1866718386
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated https://github.com/corngood/nixpkgs/tree/omnisharp-roslyn with a fixed version that passes all the package tests.

@GaetanLepage you can update this PR with it if you like.

This will change the default sdk used by omnisharp-roslyn to sdk 8.

I wonder if we should take this opportunity to abandon the concept of a default sdk.  As it is, if you want to use sdk 6/7, you'll end up with two sdks in your closure.

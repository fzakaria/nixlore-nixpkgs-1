From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.pytensor
Date: Tue, 26 Nov 2024 19:52:38 +0000
Message-ID: <327140.c2501797604@nixpkgs.nixlore.dev>
In-Reply-To: <327140@nixpkgs.nixlore.dev>
References: <327140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327140#issuecomment-2501797604
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like tensorflow was updated to point to tensorflow-bin (https://github.com/NixOS/nixpkgs/pull/345658). This no longer has a build failure.

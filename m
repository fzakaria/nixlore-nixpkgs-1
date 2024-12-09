From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python3Packages.globus-sdk: 3.45.0 -> 3.48.0
Date: Mon, 09 Dec 2024 01:52:10 +0000
Message-ID: <363084.c2526618365@nixpkgs.nixlore.dev>
In-Reply-To: <363084@nixpkgs.nixlore.dev>
References: <363084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363084#issuecomment-2526618365
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.globus-sdk python311Packages.globus-sdk.passthru.tests python312Packages.globus-sdk python312Packages.globus-sdk.passthru.tests

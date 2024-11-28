From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wagtail: 6.2.2 -> 6.3.1
Date: Thu, 28 Nov 2024 10:23:44 +0000
Message-ID: <359799.c2505766498@nixpkgs.nixlore.dev>
In-Reply-To: <359799@nixpkgs.nixlore.dev>
References: <359799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359799#issuecomment-2505766498
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests fail because of a missing dependency in the test environment. [This PR](https://github.com/NixOS/nixpkgs/pull/359811) fixes it.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.floorp: fix the eval
Date: Wed, 12 Mar 2025 22:37:41 +0000
Message-ID: <389369.c2719279439@nixpkgs.nixlore.dev>
In-Reply-To: <389369@nixpkgs.nixlore.dev>
References: <389369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389369#issuecomment-2719279439
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct fix is to migrate these two to runTest as well. See #389380.

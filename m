From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.95.0 -> 0.96.0
Date: Fri, 26 Jul 2024 15:29:51 +0000
Message-ID: <329681.c2253005072@nixpkgs.nixlore.dev>
In-Reply-To: <329681@nixpkgs.nixlore.dev>
References: <329681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329681#issuecomment-2253005072
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is a pattern for the failed tests we can try to add the pattern to ignore the tests.
If there isnt we can disable check and add a comment saying that too many tests fail for now.

For the query plugin it looks like its missing curl as a dependency. Im not sure how to include curl for a rust project. If you find an example of rust project using curl, you can copy, otherwise we have to figure it out. We can try by adding curl to the dependencies and see if that fixes the issue.

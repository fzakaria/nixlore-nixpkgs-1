From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: fix build hash, add versionCheckHook
Date: Fri, 14 Mar 2025 21:13:23 +0000
Message-ID: <389854.r2686855434@nixpkgs.nixlore.dev>
In-Reply-To: <389854@nixpkgs.nixlore.dev>
References: <389854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389854#pullrequestreview-2686855434
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest you move your `versionCheckProgram` down, because it only has a single use

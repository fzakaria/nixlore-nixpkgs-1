From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/path: properly handle /. in hasStorePathPrefix
Date: Sun, 13 Jul 2025 08:33:14 +0000
Message-ID: <389497.r3013976931@nixpkgs.nixlore.dev>
In-Reply-To: <389497@nixpkgs.nixlore.dev>
References: <389497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389497#pullrequestreview-3013976931
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1: 
No documentation change needed.
Test case tests the right behavior.
Test case is complete, because `hasStorePathPrefix` ensures that the type is _path_ and the root can only be represented in one way. Other paths have components.

Reviewed-by: roberth <roberth@users.noreply.github.com>

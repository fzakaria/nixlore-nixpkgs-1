From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: keep VERSION in header file
Date: Thu, 03 Apr 2025 13:07:20 +0000
Message-ID: <395689.c2775732596@nixpkgs.nixlore.dev>
In-Reply-To: <395689@nixpkgs.nixlore.dev>
References: <395689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395689#issuecomment-2775732596
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be a good idea to use the postFetch hook, extract the commit it, then delete the .git directory ? This would prevent the .git directory in subsequent phases. WDYT?

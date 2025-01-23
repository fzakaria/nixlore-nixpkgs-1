From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stract: remove
Date: Thu, 23 Jan 2025 13:41:12 +0000
Message-ID: <376086.c2609840182@nixpkgs.nixlore.dev>
In-Reply-To: <376086@nixpkgs.nixlore.dev>
References: <376086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376086#issuecomment-2609840182
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the package is likely to be useful, go ahead, although it doesn't seem to have been so far…  When you do, please use `useFetchCargoVendor`, as I caught the incorrect source hash as part of an urgent treewide migration to that API.  That work really should be finished by the start of the next staging cycle, so if the package isn't fixed by then I'll drop it temporarily and then it can be added back once it's working.

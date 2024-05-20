From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.13.5 -> 1.14.3
Date: Mon, 20 May 2024 01:08:34 +0000
Message-ID: <311188.c2119496485@nixpkgs.nixlore.dev>
In-Reply-To: <311188@nixpkgs.nixlore.dev>
References: <311188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311188#issuecomment-2119496485
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely related to #294725 - would explain why it failed, then passed - subsequent runs probably had the test build from the previous round of linux tests available in the cache and could download and run it

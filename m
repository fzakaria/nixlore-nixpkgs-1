From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.textual: 0.72.0 -> 0.79.0
Date: Fri, 23 Aug 2024 22:23:53 +0000
Message-ID: <333360.c2307881805@nixpkgs.nixlore.dev>
In-Reply-To: <333360@nixpkgs.nixlore.dev>
References: <333360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333360#issuecomment-2307881805
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it still breaks

Where? I added the group argument and it now passes, because it runs all the related tests from the group in a single thread. The run you linked appears to be from before I added the extra flag, from what I can tell.

From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Thu, 07 Nov 2024 17:06:51 +0000
Message-ID: <344216.c2462785016@nixpkgs.nixlore.dev>
In-Reply-To: <344216@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#issuecomment-2462785016
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we merge this one before it solves the issue with wrapped and payload.
https://github.com/NixOS/nixpkgs/pull/350906

Which would clean those changes.

We can then merge only the lazy part

I can open up seperate PR for only the name placeholder.

I'll keep this PR. And opened up a new one to `init attrsWith {lazy }`

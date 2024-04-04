From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: Add a script for md reformatting
Date: Thu, 04 Apr 2024 06:05:24 +0000
Message-ID: <300430.c2036258140@nixpkgs.nixlore.dev>
In-Reply-To: <300430@nixpkgs.nixlore.dev>
References: <300430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300430#issuecomment-2036258140
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be possible to achieve this with https://github.com/markdownlint/markdownlint/blob/main/docs/RULES.md#md046---code-block-style or https://github.com/DavidAnson/markdownlint/blob/main/doc/md046.md, too. Those tools could possibly also flag other issues with markdown files?

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet: add SRI hash support to dotnet packages
Date: Thu, 04 Jul 2024 13:23:21 +0000
Message-ID: <324526.c2208982368@nixpkgs.nixlore.dev>
In-Reply-To: <324526@nixpkgs.nixlore.dev>
References: <324526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324526#issuecomment-2208982368
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can update that but not running it?

Sorry, I'm not sure what you mean.  The script simply runs `fetch-deps` on everything in nixpkgs.  I just thought that might be helpful.

It wouldn't fix the 'global tool' hashes.

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mono: fix build on gcc 14
Date: Mon, 06 Jan 2025 19:27:17 +0000
Message-ID: <370711.c2573768916@nixpkgs.nixlore.dev>
In-Reply-To: <370711@nixpkgs.nixlore.dev>
References: <370711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370711#issuecomment-2573768916
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should now fix everything broken by GCC 14.  I'm not against trying to remove these old mono versions, but I'd like to get fixes in first, in case we want to bisect future changes.

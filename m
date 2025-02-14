From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.02 -> 6.34.04
Date: Fri, 14 Feb 2025 21:31:44 +0000
Message-ID: <367549.c2660309057@nixpkgs.nixlore.dev>
In-Reply-To: <367549@nixpkgs.nixlore.dev>
References: <367549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367549#issuecomment-2660309057
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @veprbl, I got it now. We need to mimic this patch here for the builtin libpng in the libafterimage fork in ROOT:
   * https://github.com/NixOS/nixpkgs/pull/362685

I updated the PR accordingly.

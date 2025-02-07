From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonarr: upgrade to dotnet 8 and 4.0.11.2680 -> 4.0.12.2823
Date: Fri, 07 Feb 2025 19:04:15 +0000
Message-ID: <380045.r2602584406@nixpkgs.nixlore.dev>
In-Reply-To: <380045@nixpkgs.nixlore.dev>
References: <380045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380045#pullrequestreview-2602584406
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hah, nice, thanks — I spent a few minutes this morning trying to find an upstream PR that might have fixed things for dotnet 8, but in the end I worried that further libraries would need patching too.

Seems reasonable to disable that additional test on MacOS.

Reviewed-by: purcell <purcell@users.noreply.github.com>

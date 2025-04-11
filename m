From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] khal: 0.11.3 -> 0.13.0
Date: Fri, 11 Apr 2025 09:20:29 +0000
Message-ID: <397896.c2796335444@nixpkgs.nixlore.dev>
In-Reply-To: <397896@nixpkgs.nixlore.dev>
References: <397896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397896#issuecomment-2796335444
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shell completion generation will probably fail when cross-compiling, so it should be made conditional, but I'm not sure what's considered the best approach on this. There are several ways this is being done across nixpkgs.

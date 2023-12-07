From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tandoor-recipes: 1.5.6 -> 1.5.10
Date: Thu, 07 Dec 2023 18:56:45 +0000
Message-ID: <272557.c1845932994@nixpkgs.nixlore.dev>
In-Reply-To: <272557@nixpkgs.nixlore.dev>
References: <272557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272557#issuecomment-1845932994
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah and you need to set `DEBUG_TOOLBAR=0` to run it, which is what the module does and how you should test it ideally.

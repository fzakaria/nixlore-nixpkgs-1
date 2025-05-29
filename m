From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: init replaceString
Date: Thu, 29 May 2025 14:43:08 +0000
Message-ID: <411547.c2919626046@nixpkgs.nixlore.dev>
In-Reply-To: <411547@nixpkgs.nixlore.dev>
References: <411547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411547#issuecomment-2919626046
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if a treewide is warranted, as there is AFAIU no performance benefit given the current implementation. I'm up for attempting a treewide however if this becomes a common review nit that block otherwise correct PRs.

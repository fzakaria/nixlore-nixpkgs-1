From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: change `${pname}` to string literal
Date: Fri, 18 Jul 2025 13:57:19 +0000
Message-ID: <336172.c3089566829@nixpkgs.nixlore.dev>
In-Reply-To: <336172@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172#issuecomment-3089566829
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most derivations are one drive-by contribution or review nitpick away from migrating to `finalAttrs`, as such I treat `let-in` and `rec` as if they are overrideable.

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetFixupHook: fix runtimeDeps on darwin
Date: Fri, 09 May 2025 01:57:54 +0000
Message-ID: <405280.c2864872796@nixpkgs.nixlore.dev>
In-Reply-To: <405280@nixpkgs.nixlore.dev>
References: <405280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405280#issuecomment-2864872796
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is https://github.com/NixOS/nixpkgs/commit/307439775f3d1cf95e6da63ee1f511073d5405ce what you meant? I don't see how it helps with rebuilds though.

Sort of, but I was thinking we'd replace the string exactly where it was.  Unfortunately I don't think it'll actually stop the derivation from changing, since the script itself is not fixed output.  This is the sort of thing 'content-addressed nix' would help with.

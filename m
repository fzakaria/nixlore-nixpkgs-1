From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.addMetaAttrs: use overrideAttrs when available
Date: Wed, 27 Aug 2025 20:35:00 +0000
Message-ID: <423615.c3229666387@nixpkgs.nixlore.dev>
In-Reply-To: <423615@nixpkgs.nixlore.dev>
References: <423615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423615#issuecomment-3229666387
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing backport, not sure I trust this to not be a breaking change out-of-tree, even if the dependence on it is of course incorrect.

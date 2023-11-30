From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Thu, 30 Nov 2023 19:54:58 +0000
Message-ID: <270558.c1834453132@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1834453132
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion would  be split  this in two commits, one changing the default and other removing the oldies.

Better granularity for future bisections *and* reversions.

From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sat, 07 Jun 2025 07:54:38 +0000
Message-ID: <403839.c2952127524@nixpkgs.nixlore.dev>
In-Reply-To: <403839@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#issuecomment-2952127524
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this new attribute be nested inside another attrset to reserve a place for more metrics in the future?

Does the design otherwise make sense?

To us it seems like this does not change a hot evaluation path.
We did not make any benchmark comparisons.

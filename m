From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix typos of enableParallelBuilding
Date: Mon, 09 Sep 2024 17:10:21 +0000
Message-ID: <340652.c2338641831@nixpkgs.nixlore.dev>
In-Reply-To: <340652@nixpkgs.nixlore.dev>
References: <340652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340652#issuecomment-2338641831
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved to staging.  These are fairly risky changes IMO.  I'll start with a nixpkgs-review and associated tests.

Does anyone know of any work being done that would help catch this or other mistakes that get passed to the shell environment?  It worries me that this is so easy.  I only found these because I made a similar typo and then went looking.

From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libguestfs: move to by-name, 1.50.1 -> 1.54.0
Date: Thu, 28 Nov 2024 18:58:49 +0000
Message-ID: <349339.c2506655494@nixpkgs.nixlore.dev>
In-Reply-To: <349339@nixpkgs.nixlore.dev>
References: <349339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349339#issuecomment-2506655494
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit https://github.com/NixOS/nixpkgs/pull/350431/commits/012e588480eb0bf9ac51991afda957a1a8bfbf27 would be needed for the backport and also https://github.com/NixOS/nixpkgs/pull/345943 since this PR enabled building `guestfsd`. 

I am also rather unfamiliar with the workflow and requirements for backports.

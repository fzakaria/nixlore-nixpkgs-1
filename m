From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfp: fix build
Date: Wed, 30 Oct 2024 20:17:10 +0000
Message-ID: <352340.c2448282944@nixpkgs.nixlore.dev>
In-Reply-To: <352340@nixpkgs.nixlore.dev>
References: <352340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352340#issuecomment-2448282944
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve looked over the changes, but I can’t test and there was one change (the finalAttrs one) which I don’t understand. I assume the by-name change is just taking the name from the file tree.

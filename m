From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/knot: wait for successful zone transfers
Date: Sun, 12 May 2024 15:31:06 +0000
Message-ID: <311085.c2106291586@nixpkgs.nixlore.dev>
In-Reply-To: <311085@nixpkgs.nixlore.dev>
References: <311085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311085#issuecomment-2106291586
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, zone transfer it is.  I had wondered... as waiting for unit to start up should eliminate the start-up SERVFAILs.

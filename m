From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: drop libssh2 from the bootstrap
Date: Fri, 29 Dec 2023 12:48:14 +0000
Message-ID: <276762.c1872056761@nixpkgs.nixlore.dev>
In-Reply-To: <276762@nixpkgs.nixlore.dev>
References: <276762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276762#issuecomment-1872056761
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `curlMinimal` should not support SCP by default?  It certainly feels surprising to me.

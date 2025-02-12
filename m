From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor tries to change into non-existent directory
Date: Wed, 12 Feb 2025 23:49:44 +0000
Message-ID: <377986.c2655103502@nixpkgs.nixlore.dev>
In-Reply-To: <377986@nixpkgs.nixlore.dev>
References: <377986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377986#issuecomment-2655103502
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not `fetchCargoVendor` trying to change into this directory but rather the `postBuild` step in `samply`. For this package specifically I have created #381595 to solve this, but I don't know if there are other packages that rely on the old behavior to override dependencies.

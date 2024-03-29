From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.hdf5r: fix issue with missing files
Date: Fri, 29 Mar 2024 03:48:20 +0000
Message-ID: <299863.c2026590252@nixpkgs.nixlore.dev>
In-Reply-To: <299863@nixpkgs.nixlore.dev>
References: <299863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299863#issuecomment-2026590252
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved in #298837 by leveraging `Rhdf5lib`'s hdf5 library. We can bump that version if we need it to be newer.

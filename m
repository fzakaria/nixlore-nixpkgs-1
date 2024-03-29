From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rPackages.hdf5r: fix compile error
Date: Fri, 29 Mar 2024 03:45:12 +0000
Message-ID: <291004.c2026586724@nixpkgs.nixlore.dev>
In-Reply-To: <291004@nixpkgs.nixlore.dev>
References: <291004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291004#issuecomment-2026586724
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in #298837 by leveraging `Rhdf5lib`'s library. If we need a newer version we can work on updating `Rhdf5lib`.

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: salt version override on channel 24.05
Date: Sun, 09 Feb 2025 02:38:51 +0000
Message-ID: <319613.c2646036627@nixpkgs.nixlore.dev>
In-Reply-To: <319613@nixpkgs.nixlore.dev>
References: <319613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319613#issuecomment-2646036627
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unreasonable to expect that nixpkgs would support versions of a package that _aren't_ in nixpkgs. If you need an older version, you may have to just copy the package expression, edit, and `callPackage` it yourself.

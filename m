From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression: rustc changing its derivation name causes issues with nix-env
Date: Fri, 22 Mar 2024 23:20:06 +0000
Message-ID: <297544.c2016102487@nixpkgs.nixlore.dev>
In-Reply-To: <297544@nixpkgs.nixlore.dev>
References: <297544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297544#issuecomment-2016102487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a core problem of nix-env and got fixed by tracking the attr in nix profile instead of the pname. Nixpkgs never guaranteed stable pnames and for example of you install any version of python, this is an issue since years.

I don't think we should hard restrict ourselves in changes just to Support nix-env which is hardly discouraged to be used anyway. Since there are multiple similar issues about nix-env, I am closing this.

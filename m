From: "nmeum" <nmeum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-git: 0.9.0 -> 0.10.0, modernize
Date: Wed, 10 Sep 2025 11:17:11 +0000
Message-ID: <424430.c3274500643@nixpkgs.nixlore.dev>
In-Reply-To: <424430@nixpkgs.nixlore.dev>
References: <424430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424430#issuecomment-3274500643
X-GitHub-Login: nmeum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be backported to stable as the Guix version in stable is incompatible with guile-git 0.9.0 (it requires the `graph-descendant?` procedure added in guile-git 0.10.0)

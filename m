From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: add desktop-item
Date: Wed, 08 Jan 2025 01:17:03 +0000
Message-ID: <371912.c2576519076@nixpkgs.nixlore.dev>
In-Reply-To: <371912@nixpkgs.nixlore.dev>
References: <371912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371912#issuecomment-2576519076
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Daholli @paschoal Btw, if you ever need to test a single package like this by actually installing it, you can checkout the branch of the PR, and than just run `nix profile install .#package-name-here` to install it, just dont forget to uninstall it after as well. 

Easier than making a overlay and testing it like that.

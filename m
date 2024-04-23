From: "behrica" <behrica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: leiningen always uses java from package 'jdk"
Date: Tue, 23 Apr 2024 11:50:51 +0000
Message-ID: <306267.c2072091633@nixpkgs.nixlore.dev>
In-Reply-To: <306267@nixpkgs.nixlore.dev>
References: <306267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306267#issuecomment-2072091633
X-GitHub-Login: behrica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jdk seems to be "hardcoded" by ths line:
https://github.com/NixOS/nixpkgs/blob/4c62c9792c90c78a6029b49d3a91f1bb733afaba/pkgs/development/tools/build-managers/leiningen/default.nix#L24

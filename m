From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server: copilot-language-server fails to lauch
Date: Sat, 22 Mar 2025 10:50:09 +0000
Message-ID: <391730.c2745208800@nixpkgs.nixlore.dev>
In-Reply-To: <391730@nixpkgs.nixlore.dev>
References: <391730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391730#issuecomment-2745208800
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brianmcgillion could you try running `nix run github:arunoruto/flake#copilot-language-server -L -- --version` again?
I wrapped the package in an FHS env with the c/c++ dependency. Hope this helps to resolve this issue...

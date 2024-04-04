From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible regression using fetchTarball
Date: Thu, 04 Apr 2024 22:08:29 +0000
Message-ID: <301376.c2038332592@nixpkgs.nixlore.dev>
In-Reply-To: <301376@nixpkgs.nixlore.dev>
References: <301376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301376#issuecomment-2038332592
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you were right the first time: this is a bug in nix, not nixpkgs. (`builtins` is defined by the nix interpreter, not nixpkgs)

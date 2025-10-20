From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Mon, 20 Oct 2025 00:09:02 +0000
Message-ID: <373790.c3420083180@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-3420083180
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some odd reason nix is using python 2 when I specify the generic `python` in the package arguments. When I try to use `python3` in the arguments, I get an error that I should use the generic python. This is also happening in my derivation for `lxns` when I use `buildPythonPackage` directly!

What am I to do? :<

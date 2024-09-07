From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luarocks-packages-updater` script is flaky
Date: Sat, 07 Sep 2024 15:41:18 +0000
Message-ID: <339236.c2335589466@nixpkgs.nixlore.dev>
In-Reply-To: <339236@nixpkgs.nixlore.dev>
References: <339236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2335589466
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try running it with --debug=DEBUG and you might see the real error. It runs updates in parallel, which might explain why you dont see the same output everytime

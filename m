From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vagrant
Date: Fri, 06 Dec 2024 07:36:44 +0000
Message-ID: <348938.c2522356902@nixpkgs.nixlore.dev>
In-Reply-To: <348938@nixpkgs.nixlore.dev>
References: <348938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348938#issuecomment-2522356902
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was curious to see what caused vagrant to stop building. According to git bisect it is a48704428792db4901fd41bc940f4e610a4edd00 ("ruby: 3.3.4 -> 3.3.5 (#340137)").

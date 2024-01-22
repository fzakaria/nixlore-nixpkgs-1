From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir-ls does not have up-to-date script files
Date: Mon, 22 Jan 2024 12:24:04 +0000
Message-ID: <276573.c1903896462@nixpkgs.nixlore.dev>
In-Reply-To: <276573@nixpkgs.nixlore.dev>
References: <276573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276573#issuecomment-1903896462
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpatterbee we made some tests for your idea in https://github.com/NixOS/nixpkgs/pull/282842
unfortunately it's not as straightfoward as just changing the expression.
elixir-ls tries to install itself from source, which is less than ideal.
Just to say that there is a bit more to figure out that riddle.

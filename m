From: "asandikci" <asandikci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201601w: init at 1.0.1
Date: Mon, 03 Jun 2024 12:46:48 +0000
Message-ID: <316496.c2145116890@nixpkgs.nixlore.dev>
In-Reply-To: <316496@nixpkgs.nixlore.dev>
References: <316496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316496#issuecomment-2145116890
X-GitHub-Login: asandikci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw. since this is a cups driver, shouldn't its name start with cups- as is the case for other cups drivers?

I'm not familiar with nix development and naming sections but If we should add cups prefix, shouldn't we also fix other epson packages (epson-201401w, epson-201106w, epson_201207w etc.)

epson_201601w
epson-201601w
cups-epson-201601w
cups_epson_201601w

which one is better?

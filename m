From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-satellite service fails to start
Date: Mon, 23 Sep 2024 09:54:39 +0000
Message-ID: <343921.c2367738788@nixpkgs.nixlore.dev>
In-Reply-To: <343921@nixpkgs.nixlore.dev>
References: <343921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343921#issuecomment-2367738788
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> line 3: syntax error near unexpected token `lambda'

Oh wait. This line indicates the wrapper is executed through bash, while it clearly has a python shebang?!

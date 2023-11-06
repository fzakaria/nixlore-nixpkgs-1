From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system option internal does not propagate type submodule
Date: Mon, 06 Nov 2023 12:29:33 +0000
Message-ID: <265550.c1794713612@nixpkgs.nixlore.dev>
In-Reply-To: <265550@nixpkgs.nixlore.dev>
References: <265550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265550#issuecomment-1794713612
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, `internal = true; visible = "shallow";` would behave the same as `visible = false;`.
The only difference would be that you say that it's internal, but I don't think this has any other effect in terms of the machinery.

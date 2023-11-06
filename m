From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-desktop: make libXcursor hack optional
Date: Mon, 06 Nov 2023 23:56:52 +0000
Message-ID: <265894.c1797051539@nixpkgs.nixlore.dev>
In-Reply-To: <265894@nixpkgs.nixlore.dev>
References: <265894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265894#issuecomment-1797051539
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to backport the telegram-desktop updates to stable, AFAIK mixing (graphical) software from different channels creates a lot of issues (from input methods, to opengl drivers) and what you've experiences is just an example from them.

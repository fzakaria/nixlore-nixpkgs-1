From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Is explicit `pythonImportsCheckHook` desirable?
Date: Mon, 08 Jan 2024 21:16:57 +0000
Message-ID: <279667.c1881834799@nixpkgs.nixlore.dev>
In-Reply-To: <279667@nixpkgs.nixlore.dev>
References: <279667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279667#issuecomment-1881834799
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is undesired, adding it unconditionally breaks cross compilation.

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PySide6 rebuilds Qt WebEngine
Date: Mon, 29 Jul 2024 00:19:12 +0000
Message-ID: <330736.c2254724927@nixpkgs.nixlore.dev>
In-Reply-To: <330736@nixpkgs.nixlore.dev>
References: <330736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330736#issuecomment-2254724927
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I’m not sure I understand – isn’t the Python just used to run build tools for the Qt build?

AFAIK, yes.

> Does the Python version used “leak” to the outside in any way that matters?

It does leak through propagated dependencies, whether that matters or not is another question.

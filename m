From: "mi-ael" <mi-ael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvas-smb on Darwin
Date: Mon, 21 Oct 2024 17:27:33 +0000
Message-ID: <349285.c2427314782@nixpkgs.nixlore.dev>
In-Reply-To: <349285@nixpkgs.nixlore.dev>
References: <349285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349285#issuecomment-2427314782
X-GitHub-Login: mi-ael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

i agree with your assessment that this seems to be a upstream issue. From reading the docs (https://greenbone.github.io/docs/latest/22.4/source-build/index.html#openvas-smb) it seems that openvas-smb currently does not even build on all officially supported systems.

I don't have the necessary hardware to develop a patch for this package to build on darwin.

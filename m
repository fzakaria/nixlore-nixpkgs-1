From: "esibun" <esibun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Grayjay Desktop
Date: Mon, 23 Dec 2024 15:42:57 +0000
Message-ID: <366543.c2559926987@nixpkgs.nixlore.dev>
In-Reply-To: <366543@nixpkgs.nixlore.dev>
References: <366543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366543#issuecomment-2559926987
X-GitHub-Login: esibun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per upstream, as of version 3 if we remove Grayjay.Desktop.CEF/Portable prior to compilation, the package should write out to a directory in $HOME instead of writing to the working directory.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kcmutils: add option to remove dependency on `qtspeech` and other accessiblity packages
Date: Tue, 26 Mar 2024 09:33:55 +0000
Message-ID: <299101.c2019936514@nixpkgs.nixlore.dev>
In-Reply-To: <299101@nixpkgs.nixlore.dev>
References: <299101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299101#issuecomment-2019936514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually tried that with an overlay but gave up when it triggered a browser rebuild. Unless the packages can load the libraries on demand, i don't think we can reasonable achieve this.

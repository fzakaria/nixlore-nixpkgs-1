From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: add option to build with Python binding
Date: Sun, 03 Dec 2023 16:36:32 +0000
Message-ID: <271233.c1837533116@nixpkgs.nixlore.dev>
In-Reply-To: <271233@nixpkgs.nixlore.dev>
References: <271233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271233#issuecomment-1837533116
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think doing a passthru so that plugins get the right set of linkable dependencies is the right way forward. Would you be willing to write a patch for this? If not we may want to revert for a day or two until one of us can get some time to do it.

/cc @hzeller, who maintains the synlig work

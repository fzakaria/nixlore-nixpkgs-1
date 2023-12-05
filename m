From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: groff: renders weird ~ and ^ characters in man pages under UTF-8, since 1.23
Date: Tue, 05 Dec 2023 22:02:49 +0000
Message-ID: <271810.c1841690954@nixpkgs.nixlore.dev>
In-Reply-To: <271810@nixpkgs.nixlore.dev>
References: <271810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271810#issuecomment-1841690954
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for digging into this @bryango, very well done and much appreciated! 🙏
I mistook `site.tmac` as a groff global customisation forgetting about the `postInstall` in groff's default.nix.

After a bit more research I went ahead and created #272363, would you be willing to test that?

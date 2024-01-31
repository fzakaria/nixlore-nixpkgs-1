From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/` does not need to be mounted if `roothash` is specified in the kernel command line
Date: Wed, 31 Jan 2024 12:14:46 +0000
Message-ID: <285254.c1918991034@nixpkgs.nixlore.dev>
In-Reply-To: <285254@nixpkgs.nixlore.dev>
References: <285254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285254#issuecomment-1918991034
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need better handling of `root=` stuff anyway, as evidenced by https://github.com/NixOS/nixpkgs/pull/282022. Systemd supports a variety of ways of specifying the root file system, and we need to reflect that as best as possible in nixos. So I think this issue is part of a broader concept we need to flesh out.

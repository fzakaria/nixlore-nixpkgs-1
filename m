From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sun, 12 Nov 2023 00:24:53 +0000
Message-ID: <265375.r1726142734@nixpkgs.nixlore.dev>
In-Reply-To: <265375@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#pullrequestreview-1726142734
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet to take this for a spin, but here some nits and a question:

When would one ever use `venvShellHook` if this hook exists? Would it make sense to modify `venvShellHook` to install in editable mode?

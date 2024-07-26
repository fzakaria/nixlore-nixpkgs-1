From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.ms-vscode-cpptools: 1.20.5 -> 1.21.4
Date: Fri, 26 Jul 2024 13:16:40 +0000
Message-ID: <330165.c2252746173@nixpkgs.nixlore.dev>
In-Reply-To: <330165@nixpkgs.nixlore.dev>
References: <330165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330165#issuecomment-2252746173
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why change the auto patching?

`cpptools`, `cpptools-srv` and `cpptools-wordexp`  are statically linked now which `autoPatchElfHook` deals with gracefully and manual patching fails.

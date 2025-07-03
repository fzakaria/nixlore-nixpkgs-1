From: "davidsierradz" <davidsierradz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-json-languageserver: migrate from nodePackages
Date: Thu, 03 Jul 2025 17:17:20 +0000
Message-ID: <418336.c3033000850@nixpkgs.nixlore.dev>
In-Reply-To: <418336@nixpkgs.nixlore.dev>
References: <418336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418336#issuecomment-3033000850
X-GitHub-Login: davidsierradz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we remove `vscode-json-language-server` output from `vscode-langservers-extracted`?

```
error: collision between `/nix/store/vbk9blw37mhp7syzkhy9y5jwdczgsfxp-vscode-langservers-extracted-4.10.0/bin/vscode-json-language-server' and `/nix/store/xkjiq37cdp0ds99rrmsid2vnaims851f-vscode-json-languageserver-1.3.4/bin/vscode-json-language-server'
```

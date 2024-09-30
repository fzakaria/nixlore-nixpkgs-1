From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lltex-ls-plus: init at 17.0.1; vscode-extensions.ltex-plus.vscode-ltex-plus: init at 14.0.2
Date: Mon, 30 Sep 2024 13:12:06 +0000
Message-ID: <342724.c2383155106@nixpkgs.nixlore.dev>
In-Reply-To: <342724@nixpkgs.nixlore.dev>
References: <342724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342724#issuecomment-2383155106
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Shouldn't this also add the vscode extension as well?
> 
> I was thinking that the extension (`vscode-ltex-plus`) could be a separate pull request, if anyone is interested. Personally, I am using `github:nix-community/nix-vscode-extensions` to get the extension, and then configure it so that it uses the binary from this package (by setting the vscode option `ltex.ltex-ls.path` and also `ltex.java.path`).
> 
> Note that if we want to package the extension `vscode-ltex-plus`, we'd probably want to use the "offline" source, which already contains the binary from this package. Otherwise, the extension will just try to download the binary into the store path, which is doomed to fail. So these two packages don't really go together.

It could be the same PR, but has to be a different commit :3

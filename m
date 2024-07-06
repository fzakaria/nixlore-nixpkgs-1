From: "gungun974" <gungun974@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Sat, 06 Jul 2024 18:26:10 +0000
Message-ID: <320463.c2211842095@nixpkgs.nixlore.dev>
In-Reply-To: <320463@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#issuecomment-2211842095
X-GitHub-Login: gungun974
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @petertriho Thanks, I didn't think of that!
> 
> With that said, how about using `makeWrapper` to disable the logger, so that we don't have to configure lsp clients differently when using this package with nix ?

I think this issue about the logger is more out of scope of what my PR want to do.

This PR is technically about packaging `fish-lsp` to add this LSP to nixpkgs, not changing the default behavior from the application author with a wrapper.

Nevertheless I don't think `fish-lsp` should have output some log by default since logging is for debug. So the best way and cleaner way to fix that issue should start with an issue on the `fish-lsp` github about disabled logging by default.

Feel free to open this issue if you think it's that important to bother:

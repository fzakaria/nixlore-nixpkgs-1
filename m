From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ranger: Can't `. ranger` to keep current directory
Date: Tue, 23 Jul 2024 13:53:32 +0000
Message-ID: <265438.c2245323744@nixpkgs.nixlore.dev>
In-Reply-To: <265438@nixpkgs.nixlore.dev>
References: <265438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265438#issuecomment-2245323744
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A possible workaround is to use [yazi](https://github.com/sxyazi/yazi), which has a that functionality available as an alias as well:

Sorry, I don't understand. How does that help work around the problem here?

I tried `nix-shell -p yazi` and then both `yazi` and `. yazi` but neither allowed me to exit the file manager while preserving the current directory when returning to the shell.

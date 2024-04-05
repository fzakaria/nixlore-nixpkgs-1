From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Fri, 05 Apr 2024 23:51:22 +0000
Message-ID: <287908.c2040787524@nixpkgs.nixlore.dev>
In-Reply-To: <287908@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#issuecomment-2040787524
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So that means I shouldn't be copying the public/settings.json? Sorry if I am misunderstanding it.
> The main thing, I believe, is that the `$_config_dir` should be the upper layer in the unionfs, and the `$_SHAREPREFIX` should be the lower one. Currently it seems to be reversed in your script. When the layers in the unionfs-fuse invocation are reversed, the workaround with renaming `public` and `default` folders in the SillyTavern distribution is no longer required, since unionfs will correctly replace the Nix-provided files with the user-supplied ones where appropriate. Hopefully, SillyTavern doesn't clobber its own code.

I tested it and it works, appreciate you :)

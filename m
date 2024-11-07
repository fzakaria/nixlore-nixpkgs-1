From: "Antares0982" <Antares0982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: setuptools for python39
Date: Thu, 07 Nov 2024 11:47:25 +0000
Message-ID: <353830.c2462030978@nixpkgs.nixlore.dev>
In-Reply-To: <353830@nixpkgs.nixlore.dev>
References: <353830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353830#issuecomment-2462030978
X-GitHub-Login: Antares0982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I bypass this issue meanwhile?

Use `packageOverrides` and apply the patch above, see
https://github.com/Antares0982/pyyjson/blob/f49da0b55ab85908ea2edd1b6324cce6a323b8e3/dev_tools/shell.nix#L7

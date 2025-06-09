From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 09 Jun 2025 14:44:51 +0000
Message-ID: <413255.c2956014305@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2956014305
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you are talking about patching FEX sources so it has a reference to the store path where it's installed, you can try substituteInPlace/replaceVars with $out

Perfect, thanks! The correct paths are now baked into the FEX executables, so now the only configuration needed is ticking the FEXConfig checkboxes for libraries that should be forwarded.

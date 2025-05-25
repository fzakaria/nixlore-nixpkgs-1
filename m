From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security/pam.nix` - Add option `extraText`
Date: Sun, 25 May 2025 19:39:12 +0000
Message-ID: <410897.c2908036159@nixpkgs.nixlore.dev>
In-Reply-To: <410897@nixpkgs.nixlore.dev>
References: <410897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410897#issuecomment-2908036159
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's in a submodule, and in any case, adding a new option won't change much, the cause is how the default for `text` gets set:

https://github.com/NixOS/nixpkgs/blob/886356e9f87a19221db51e90adb55599a1eb28e2/nixos/modules/security/pam.nix#L685

Hence you can use the same function when you set `text`.

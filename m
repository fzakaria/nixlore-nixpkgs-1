From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] b2sdk: 2.5.1 -> 2.6.0
Date: Thu, 14 Nov 2024 05:32:41 +0000
Message-ID: <355141.c2475454440@nixpkgs.nixlore.dev>
In-Reply-To: <355141@nixpkgs.nixlore.dev>
References: <355141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355141#issuecomment-2475454440
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whoops, sorry about that. I will fix.
> 
> This is something I don't yet understand about Nixpkgs - why the version number seems disconnected from what's actually downloaded.

For a sanity check, you could add:

```nix
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
```

If this package provides a binary... otherwise, if it's just an SDK you'd have to get more creative.

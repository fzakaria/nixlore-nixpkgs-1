From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camilladsp: init at 3.0.1
Date: Sun, 04 May 2025 06:13:44 +0000
Message-ID: <403234.c2849032237@nixpkgs.nixlore.dev>
In-Reply-To: <403234@nixpkgs.nixlore.dev>
References: <403234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403234#issuecomment-2849032237
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Defelo @Mic92 @figsoda 
So its officially no more recommended to use nix-init?

When a list of 9 manual code modifications are needed to get a style guide compliant result for a pretty basic standard pkg? I was quiet happy with nix-init recommendation (see initial PR commit). It may not reflected the latest style guide, but the result compiled out-of-the box and passed all github compliance checks. Merging all required changes ending in pool of eval/check/fmt compliance failures and needs a rebase.

Is there a different official recommended tool chain that produces better results than nix-init?

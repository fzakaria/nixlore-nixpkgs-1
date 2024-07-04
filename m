From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: split includes to separate output
Date: Thu, 04 Jul 2024 17:12:01 +0000
Message-ID: <324400.c2209366265@nixpkgs.nixlore.dev>
In-Reply-To: <324400@nixpkgs.nixlore.dev>
References: <324400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324400#issuecomment-2209366265
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CyberShadow I'm not sure you can avoid `removeReferencesTo` because IIRC each exception has the filename in it, which means Nix will keep references to bootstrap and/or Phobos around.

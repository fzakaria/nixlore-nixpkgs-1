From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: pyopenssl >= 24.3.0 not supported
Date: Thu, 29 May 2025 15:05:43 +0000
Message-ID: <379291.c2919691159@nixpkgs.nixlore.dev>
In-Reply-To: <379291@nixpkgs.nixlore.dev>
References: <379291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379291#issuecomment-2919691159
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vendoring is actually not the problem. This is the problematic line:

https://github.com/NixOS/nixpkgs/blob/b7f861a97085192c0186f61fd1646da3a70d9f1d/pkgs/tools/admin/google-cloud-sdk/default.nix#L30

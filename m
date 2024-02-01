From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/security/wrappers: limit argv0 to 512 bytes
Date: Thu, 01 Feb 2024 19:14:15 +0000
Message-ID: <285587.c1922046201@nixpkgs.nixlore.dev>
In-Reply-To: <285587@nixpkgs.nixlore.dev>
References: <285587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285587#issuecomment-1922046201
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the mitigation ♥️ and yes I agree it is less likely to break something than overriding argv[0].

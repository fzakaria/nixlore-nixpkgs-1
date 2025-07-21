From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_111{,-bin}: 1.11.5 -> 1.11.6
Date: Mon, 21 Jul 2025 02:42:16 +0000
Message-ID: <424505.c3095066970@nixpkgs.nixlore.dev>
In-Reply-To: <424505@nixpkgs.nixlore.dev>
References: <424505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424505#issuecomment-3095066970
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, disabling `doInstallCheck` should suffice to have a working build. The test failure on Ryzen seems more likely to be an upstream issue than here.

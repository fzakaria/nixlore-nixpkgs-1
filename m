From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: drop unused args, refactor darwin sdks
Date: Wed, 16 Oct 2024 19:10:45 +0000
Message-ID: <349052.c2417726710@nixpkgs.nixlore.dev>
In-Reply-To: <349052@nixpkgs.nixlore.dev>
References: <349052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349052#issuecomment-2417726710
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the pattern is different and simpler now in `staging-next` after https://github.com/NixOS/nixpkgs/pull/346043. (Though this form will still work for compatibility.)

Edit: Actually, it will need fixing, because you’re depending on the filesystem contents of the framework derivations which is no longer supported. (Probably just dropping those lines will work, though.)

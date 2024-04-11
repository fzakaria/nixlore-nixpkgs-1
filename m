From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/davfs2: fix rfc42 conversion, make settings and extraConfig mutually exclusive, and other cleanup
Date: Thu, 11 Apr 2024 20:35:34 +0000
Message-ID: <302689.c2050493443@nixpkgs.nixlore.dev>
In-Reply-To: <302689@nixpkgs.nixlore.dev>
References: <302689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302689#issuecomment-2050493443
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think the manpage is wrong; it claims that `"` and `'` need to be escaped when quoting, but I don't see a reason for escaping `'` - they probably intended to say that `"` and `\` should be escaped, and messed up a copy-paste somewhere...

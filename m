From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/davfs2: fix rfc42 conversion, make settings and extraConfig mutually exclusive, and other cleanup
Date: Thu, 11 Apr 2024 21:38:26 +0000
Message-ID: <302689.c2050597700@nixpkgs.nixlore.dev>
In-Reply-To: <302689@nixpkgs.nixlore.dev>
References: <302689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302689#issuecomment-2050597700
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it to escape double-quotes and backslashes. I think that makes far more sense given the context of the manpage.

Should be good to go now.

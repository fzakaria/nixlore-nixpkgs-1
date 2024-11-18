From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uhd: 4.6.0.0 -> 4.7.0.0
Date: Mon, 18 Nov 2024 14:55:56 +0000
Message-ID: <349079.c2483291311@nixpkgs.nixlore.dev>
In-Reply-To: <349079@nixpkgs.nixlore.dev>
References: <349079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349079#issuecomment-2483291311
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking into this :) FWIW, it’s not super urgent to resolve this especially as the Gforth fork is a problem on its own in terms of PCRE, and SWIG is (hopefully!) not getting exposed to untrusted user input anyway, but I do just want to make sure we’re moving forward rather than backwards on this.

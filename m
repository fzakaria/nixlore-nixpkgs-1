From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lisp modules - removal of previous variants
Date: Sun, 26 May 2024 21:58:46 +0000
Message-ID: <304656.c2132408513@nixpkgs.nixlore.dev>
In-Reply-To: <304656@nixpkgs.nixlore.dev>
References: <304656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304656#issuecomment-2132408513
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, this showed up as a surprise change for TVL, breaking a huge amount of packages in CI when we tried to update nixpkgs. We have our own Common Lisp infrastructure, but (used to) use the `src` attributes of things in `lispPackages`.

For breaking a whole ecosystem it would be nice if deprecation warnings were around at least for a little while before the breakage ... :(

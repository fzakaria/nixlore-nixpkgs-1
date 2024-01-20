From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chadwm
Date: Sat, 20 Jan 2024 05:43:28 +0000
Message-ID: <281587.c1901769689@nixpkgs.nixlore.dev>
In-Reply-To: <281587@nixpkgs.nixlore.dev>
References: <281587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281587#issuecomment-1901769689
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing would be missing if the package was correctly overridden, `Imlib2.h` is present in the .dev output, which is correctly picked when you add `imlib2` to the `buildInputs` of the package.

(NB `grep` is also case-sensitive, but that's not the main concern here.)

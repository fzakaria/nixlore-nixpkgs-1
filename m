From: "PeterSchlangsen" <PeterSchlangsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stash: 0.25.1 -> 0.26.1; add updateScript
Date: Sat, 15 Jun 2024 11:42:21 +0000
Message-ID: <318908.c2169381491@nixpkgs.nixlore.dev>
In-Reply-To: <318908@nixpkgs.nixlore.dev>
References: <318908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318908#issuecomment-2169381491
X-GitHub-Login: PeterSchlangsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is the wrong place to discuss this, I didn't catch the original pull request for the package, but why was it included in nixpkgs? There is an open pull request at https://github.com/NixOS/nixpkgs/pull/288428/ that covered this as well, but also

- actually built the package from source instead of using the prebuilt ones
- provided a module to use the service
- did provide an update script

The only issue blocking the original request was wording (the word "porn"), and this package didn't actually improve on that. I'd rather have the linked version in nixpkgs for the module and actually building from source.

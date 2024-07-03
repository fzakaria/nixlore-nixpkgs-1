From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.cupy
Date: Wed, 03 Jul 2024 19:14:55 +0000
Message-ID: <324351.c2207018325@nixpkgs.nixlore.dev>
In-Reply-To: <324351@nixpkgs.nixlore.dev>
References: <324351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324351#issuecomment-2207018325
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

downdating to cupy 12.3.0 builds successfully, 12.3.0 doesn't use the static lib so the build failure above doesn't occur.

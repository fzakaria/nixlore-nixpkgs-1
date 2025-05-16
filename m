From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deadd-notification-center
Date: Fri, 16 May 2025 18:42:10 +0000
Message-ID: <407249.c2887438913@nixpkgs.nixlore.dev>
In-Reply-To: <407249@nixpkgs.nixlore.dev>
References: <407249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407249#issuecomment-2887438913
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems the default GHC in nixpkgs is 9.8.4. Carrying the patch to newer GHCs seems fine to me. Do you want to do that?

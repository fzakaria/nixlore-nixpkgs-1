From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg: Key generation failed: No pinentry
Date: Mon, 17 Mar 2025 13:07:11 +0000
Message-ID: <390319.c2729442577@nixpkgs.nixlore.dev>
In-Reply-To: <390319@nixpkgs.nixlore.dev>
References: <390319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390319#issuecomment-2729442577
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try setting `programs.gnupg.agent.pinentryPackage`.

From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kommit: init at 1.6.0
Date: Thu, 11 Jul 2024 17:42:41 +0000
Message-ID: <326325.c2223521842@nixpkgs.nixlore.dev>
In-Reply-To: <326325@nixpkgs.nixlore.dev>
References: <326325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326325#issuecomment-2223521842
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a draft because there is a binary, `kommitmerge` wich tries to call `kommit`. That will fail if it's not on the `$PATH`. Now, do I have to patch something or can I pass something to `mkKdeDerivation` to add the output path to `$PATH` in the wrapper scripts?

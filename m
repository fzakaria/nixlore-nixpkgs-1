From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvas-smb on Darwin
Date: Mon, 21 Oct 2024 19:08:29 +0000
Message-ID: <349285.c2427506659@nixpkgs.nixlore.dev>
In-Reply-To: <349285@nixpkgs.nixlore.dev>
References: <349285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349285#issuecomment-2427506659
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the package should be marked as not supported for Darwin; then at least build automation won't try to build it over and over.

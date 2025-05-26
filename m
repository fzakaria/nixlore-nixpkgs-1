From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Mon, 26 May 2025 17:27:45 +0000
Message-ID: <410674.c2910321913@nixpkgs.nixlore.dev>
In-Reply-To: <410674@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#issuecomment-2910321913
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the build on darwin, please make the libselinux dependency conditional on linux

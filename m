From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Mon, 10 Jun 2024 08:18:03 +0000
Message-ID: <309156.rc1632802062@nixpkgs.nixlore.dev>
In-Reply-To: <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1632802062
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/alist.nix b/nixos/tests/alist.nix
> @@ -0,0 +1,31 @@
> +import ./make-test-python.nix (

I dont think you need `import ./make-test-python.nix (` when using `runTest`.

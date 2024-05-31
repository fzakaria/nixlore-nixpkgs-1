From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson2env: add tests
Date: Fri, 31 May 2024 04:36:33 +0000
Message-ID: <316029.rc1621698381@nixpkgs.nixlore.dev>
In-Reply-To: <316029.rc1621687862@nixpkgs.nixlore.dev>
References: <316029@nixpkgs.nixlore.dev> <316029.rc1621687862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316029#discussion_r1621698381
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ejson2env/test-decryption.nix b/pkgs/tools/admin/ejson2env/test-decryption.nix
> @@ -0,0 +1,17 @@
> +{ ejson2env, runCommand }:
> +runCommand "check-ejson2env.sh" {} ''

Is that a preferred alternative, or an FYI alternative? :)

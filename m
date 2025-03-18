From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Tue, 18 Mar 2025 16:50:57 +0000
Message-ID: <390996.rc2001510965@nixpkgs.nixlore.dev>
In-Reply-To: <390996.rc2001435955@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev> <390996.rc2001435955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#discussion_r2001510965
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/errors.py b/nixos/lib/test-driver/src/test_driver/errors.py
> @@ -0,0 +1,13 @@
> +from unittest import TestCase
> +

Done.
And I agree, `NixOSError` isn't too descriptive, changed :)

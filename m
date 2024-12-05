From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-signing-helper: init at 1.3.0, 1.3.0 -> 1.4.0
Date: Thu, 05 Dec 2024 10:24:00 +0000
Message-ID: <361907.rc1871104624@nixpkgs.nixlore.dev>
In-Reply-To: <361907.patch.cc3b37f64789@nixpkgs.nixlore.dev>
References: <361907@nixpkgs.nixlore.dev> <361907.patch.cc3b37f64789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361907#discussion_r1871104624
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16779,7 +16779,7 @@
>      name = "pandaman";
>    };
>    pandanz = {
> -    email = "gate.rules-5j@icloud.com;

This change should be squashed into the maintainer commit to keep it clean

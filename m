From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler: fix hash
Date: Wed, 06 Dec 2023 00:19:13 +0000
Message-ID: <272373.rc1416460911@nixpkgs.nixlore.dev>
In-Reply-To: <272373.rc1416392899@nixpkgs.nixlore.dev>
References: <272373@nixpkgs.nixlore.dev> <272373.rc1416392899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272373#discussion_r1416460911
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -24,7 +24,7 @@ in rec {
>        # "Server does not allow request for unadvertised object"
>        deepClone = true;

Do you think we should wait until 0.9.4 to try fix this?

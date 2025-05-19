From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i18n: Add charset related settings
Date: Mon, 19 May 2025 13:52:07 +0000
Message-ID: <408307.rc2095766018@nixpkgs.nixlore.dev>
In-Reply-To: <408307.patch.cbbd59e14e18@nixpkgs.nixlore.dev>
References: <408307@nixpkgs.nixlore.dev> <408307.patch.cbbd59e14e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408307#discussion_r2095766018
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -994,6 +994,7 @@ in
>    orthanc = runTest ./orthanc.nix;
>    owncast = handleTest ./owncast.nix { };
>    outline = handleTest ./outline.nix { };
> +  i18n = handleTest ./i18n.nix { };

This could be converted to runTest (#386873) by

- replacing handleTest → runTest
- dropping `{ }`
- deleting the first and last line in i18n.nix

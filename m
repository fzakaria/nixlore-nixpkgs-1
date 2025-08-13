From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Wed, 13 Aug 2025 08:46:19 +0000
Message-ID: <347353.rc2272548192@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2272460416@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2272460416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2272548192
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -806,6 +806,7 @@ in
>    livekit = runTest ./networking/livekit.nix;
>    limesurvey = runTest ./limesurvey.nix;
>    limine = import ./limine { inherit runTest; };
> +  linkwarden = handleTest ./web-apps/linkwarden.nix { };

done

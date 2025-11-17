From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Mon, 17 Nov 2025 04:17:44 +0000
Message-ID: <411771.rc2532645123@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2532645123
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1181,6 +1181,8 @@ in
>    peerflix = runTest ./peerflix.nix;
>    peering-manager = runTest ./web-apps/peering-manager.nix;
>    peertube = handleTestOn [ "x86_64-linux" ] ./web-apps/peertube.nix { };
> +  peroxide = runTest ./peroxide.nix;

This doesn't seem to exist

```suggestion
```

From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: use DynamicUser again, configure bind mount
Date: Wed, 28 May 2025 18:31:59 +0000
Message-ID: <410531.c2917253234@nixpkgs.nixlore.dev>
In-Reply-To: <410531@nixpkgs.nixlore.dev>
References: <410531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410531#issuecomment-2917253234
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I performed the steps outlined [here](https://github.com/NixOS/nixpkgs/pull/408902#issuecomment-2905963383), and now when I updated to this commit I'm getting this error:

```
Failed to set up special execution directory in /var/lib: File exists
Failed at step STATE_DIRECTORY spawning /nix/store/62r0qwlvv8azaq2z5c37x88q63gp89zh-prowlarr-1.35.1.5034/bin/Prowlarr: File exists
```

Edit: Figured it out. Had to delete `/var/lib/private/prowlarr`.

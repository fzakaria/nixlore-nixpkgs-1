From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefi-firmware-parser: init at 1.12
Date: Wed, 16 Oct 2024 14:28:12 +0000
Message-ID: <349032.c2417009850@nixpkgs.nixlore.dev>
In-Reply-To: <349032@nixpkgs.nixlore.dev>
References: <349032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349032#issuecomment-2417009850
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand.
This package is in 24.05 from https://github.com/NixOS/nixpkgs/pull/62100, but then it was removed from unstable with the following message in pkgs/top-level/aliases.nix:
```
uefi-firmware-parser = throw "The uefi-firmware-parser package was dropped since it was unmaintained."; # Added 2024-06-21
```
which makes it to fail the nixpkgs-vet, for the unmaintained reason which is not correct:
https://github.com/theopolis/uefi-firmware-parser/commits/master/

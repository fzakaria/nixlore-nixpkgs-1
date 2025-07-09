From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Wed, 09 Jul 2025 12:35:10 +0000
Message-ID: <413422.c3052506568@nixpkgs.nixlore.dev>
In-Reply-To: <413422@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#issuecomment-3052506568
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why ofborg dont want to run it ... and still have it queued:

`nix run .#nixosTests.nextcloud.with-enabled-apps31.driver` and `nix run .#nixosTests.nextcloud.with-enabled-apps30.driver` pass on x86:

![image](https://github.com/user-attachments/assets/8841086f-bdb5-423f-ba20-be98c64d93bb)

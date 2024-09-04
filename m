From: "chaoticryptidz" <chaoticryptidz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inputstream-adaptive: add symlink to libcdm_aarch64_loader, remove symlink for libssd_wv
Date: Wed, 04 Sep 2024 17:46:51 +0000
Message-ID: <339580.c2329649307@nixpkgs.nixlore.dev>
In-Reply-To: <339580@nixpkgs.nixlore.dev>
References: <339580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339580#issuecomment-2329649307
X-GitHub-Login: chaoticryptidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 nevermind, this still doesn't work
 ```
 2024-09-04 18:43:26.050 T:73677   error <general>: AddOnLog: inputstream.adaptive: Cannot find the cdm_aarch64_loader file
2024-09-04 18:43:26.050 T:73677   error <general>: AddOnLog: inputstream.adaptive: The decrypter library cannot be initialized.
```
maybe it can't be a symlink or the symlink needs to point to the actual derivation and not relative to the symlink'd addons directory?

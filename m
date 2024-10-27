From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Sun, 27 Oct 2024 11:40:08 +0000
Message-ID: <341058.r2397512050@nixpkgs.nixlore.dev>
In-Reply-To: <341058@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#pullrequestreview-2397512050
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] Manually checked the option list with steps from https://github.com/NixOS/ofborg/issues/344#issuecomment-2439976735

```diff
 virtualisation.directBoot.initrd
 virtualisation.diskImage
 virtualisation.diskSize
+virtualisation.diskSizeAutoSupported
 virtualisation.docker.autoPrune.dates
 virtualisation.docker.autoPrune.enable
 virtualisation.docker.autoPrune.flags
```

Reviewed-by: roberth <roberth@users.noreply.github.com>

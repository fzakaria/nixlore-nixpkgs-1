From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2: fix hash
Date: Sun, 07 Jul 2024 21:20:58 +0000
Message-ID: <325267.c2212580531@nixpkgs.nixlore.dev>
In-Reply-To: <325267@nixpkgs.nixlore.dev>
References: <325267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325267#issuecomment-2212580531
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has anyone tried `nixosTests.boot.uefiUsb`? (I might have some issues here) @ofborg build nixosTests.boot.uefiUsb

At `master`:

![image](https://github.com/NixOS/nixpkgs/assets/5861043/68c3135d-57e0-4bbb-a9fc-3e1384f2bf11)

At `superherointj:edk2-fix-hash`:

![image](https://github.com/NixOS/nixpkgs/assets/5861043/53cdb2a2-efbb-456e-bca5-7caa32620488)

`timeout reached; test terminating...`

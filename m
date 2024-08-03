From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nadesiko3: init at 3.6.22
Date: Sat, 03 Aug 2024 02:32:30 +0000
Message-ID: <317222.rc1702437017@nixpkgs.nixlore.dev>
In-Reply-To: <317222.patch.43ad022aa68c@nixpkgs.nixlore.dev>
References: <317222@nixpkgs.nixlore.dev> <317222.patch.43ad022aa68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317222#discussion_r1702437017
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nadesiko3/package-lock.json b/pkgs/by-name/na/nadesiko3/package-lock.json

Could you please submit an issue to ask the upstream to commit package-lock.json?
We do not want to commit lock files to nixpkgs if possible. (see https://github.com/NixOS/nixpkgs/issues/327064)
Adding lock files to the upstream repository should have a positive impact on the upstream development.
https://docs.npmjs.com/cli/v10/configuring-npm/package-lock-json

Also, looking at the upstream repository, it seems that all issues are written in Japanese. But I guess it doesn't matter if you post it in English.
If you need help, feel free to let me know.

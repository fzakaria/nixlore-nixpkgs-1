From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fileSystems: add enable option
Date: Thu, 18 Apr 2024 04:22:15 +0000
Message-ID: <301915.c2062962133@nixpkgs.nixlore.dev>
In-Reply-To: <301915@nixpkgs.nixlore.dev>
References: <301915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301915#issuecomment-2062962133
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are a few existing examples in nixpkgs I can think of that use this pattern, the main one I can think of being systemd.services

Yes, as I said, there are exceptions. But I also said it's usually for a good reason. `systemd.<type>.enable`, for instance, is primarily there because it can be used to disable individual units from a package added to `systemd.packages`, which otherwise would not be possible.

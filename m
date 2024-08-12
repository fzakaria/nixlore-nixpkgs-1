From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddns-updater: 2.7.0 -> 2.6.1
Date: Mon, 12 Aug 2024 19:04:07 +0000
Message-ID: <334101.c2284717929@nixpkgs.nixlore.dev>
In-Reply-To: <334101@nixpkgs.nixlore.dev>
References: <334101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334101#issuecomment-2284717929
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to stop it opening PRS for the package.

Use the magic comment: `# nixpkgs-update: no auto update`

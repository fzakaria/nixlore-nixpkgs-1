From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: Include all apps
Date: Tue, 09 Sep 2025 17:49:32 +0000
Message-ID: <418955.c3271718777@nixpkgs.nixlore.dev>
In-Reply-To: <418955@nixpkgs.nixlore.dev>
References: <418955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418955#issuecomment-3271718777
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When adding the block list for broken apps, I'm also going to make the list of license overrides a nix expression instead of the json file we currently have. Then they can both be next to each other and it will be a bit simpler to handle IMO (and we can use `lib.licenses.X` instead of strings).

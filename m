From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etesync-dav: 0.32.1 -> 0.32.1-unstable-2024-09-02
Date: Sat, 07 Sep 2024 09:40:02 +0000
Message-ID: <338651.c2335133814@nixpkgs.nixlore.dev>
In-Reply-To: <338651@nixpkgs.nixlore.dev>
References: <338651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338651#issuecomment-2335133814
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a better approach would be to update this package to latest upstream commit and remove patches since they have all been merged now.

I have tested that and it seems to work fine,

but maybe we have a reason to prefer fetchPypi over fetchFromGitHub I am not aware of

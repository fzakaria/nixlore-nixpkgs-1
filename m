From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: avoid bash argument list size limit
Date: Tue, 02 Jan 2024 01:03:51 +0000
Message-ID: <277949.c1873549112@nixpkgs.nixlore.dev>
In-Reply-To: <277949@nixpkgs.nixlore.dev>
References: <277949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277949#issuecomment-1873549112
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I realize that doc sandbox was introduced in 23.05 and I have a specialargs that override the modulesPath in order to eval, which is incorrect. But it turns out to trigger another bug...

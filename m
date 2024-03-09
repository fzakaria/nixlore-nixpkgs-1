From: "skrimix" <skrimix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: nuke sycoca on activation
Date: Sat, 09 Mar 2024 18:58:49 +0000
Message-ID: <292748.c1986949206@nixpkgs.nixlore.dev>
In-Reply-To: <292748@nixpkgs.nixlore.dev>
References: <292748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292748#issuecomment-1986949206
X-GitHub-Login: skrimix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me deleting sycoca files breaks launching applications. Some icons go blank and trying to launch broken apps does nothing or shows notifications with errors like these:
`Unknown application folder.`
`Could not read file preferred://filemanager`
And sometimes this crashes Plasma in `KSycocaFactory::allEntries()`, after which it's working again.

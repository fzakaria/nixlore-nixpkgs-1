From: "mark-boute" <mark-boute@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: buildComposer does not output vendorHash
Date: Wed, 07 Aug 2024 13:13:27 +0000
Message-ID: <332989.c2273445031@nixpkgs.nixlore.dev>
In-Reply-To: <332989@nixpkgs.nixlore.dev>
References: <332989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332989#issuecomment-2273445031
X-GitHub-Login: mark-boute
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for the fast response!

The lock file seems outdated indeed, it just didn't seem to affect my install attempt on an Ubuntu system.

For now `composerStrictValidation = false;` resolved my issue, will be posting an issue upstream.

Thanks a lot!

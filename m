From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.70.2 -> 1.70.3
Date: Fri, 11 Jul 2025 07:28:39 +0000
Message-ID: <424229.c3061020052@nixpkgs.nixlore.dev>
In-Reply-To: <424229@nixpkgs.nixlore.dev>
References: <424229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424229#issuecomment-3061020052
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

@onvik can you just switch `buildGoModule rec {` to `buildGoModule (finalAttrs: {`
If you have time ?
This is just a suggestion.

Best Regards

From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: fix migration guide for securityType
Date: Sat, 07 Sep 2024 23:55:47 +0000
Message-ID: <340401.c2336484898@nixpkgs.nixlore.dev>
In-Reply-To: <340401@nixpkgs.nixlore.dev>
References: <340401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340401#issuecomment-2336484898
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, `invalidUsers` had a default value, which is lost after this migration without any warning to the user.

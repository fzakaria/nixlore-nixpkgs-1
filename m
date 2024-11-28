From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: restrict access to dmesg
Date: Thu, 28 Nov 2024 12:46:11 +0000
Message-ID: <316161.c2506039452@nixpkgs.nixlore.dev>
In-Reply-To: <316161@nixpkgs.nixlore.dev>
References: <316161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316161#issuecomment-2506039452
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK it is already the case unless you are in the `adm`, `systemd-journal` or `wheel` group.

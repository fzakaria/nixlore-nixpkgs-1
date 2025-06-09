From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Mon, 09 Jun 2025 10:07:41 +0000
Message-ID: <414394.rc2135446627@nixpkgs.nixlore.dev>
In-Reply-To: <414394.rc2131565286@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev> <414394.rc2131565286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#discussion_r2135446627
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/refind/refind-install.py b/nixos/modules/system/boot/loader/refind/refind-install.py

I will do a PR for limine sometime soon, I don't think we could get rid of `Any`, with the current structure.

Something like this: https://github.com/JohnRTitor/nixpkgs/commit/e148a07e4625790603147fd0577f8a189afa9b91

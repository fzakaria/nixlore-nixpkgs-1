From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Sun, 18 May 2025 12:08:50 +0000
Message-ID: <407629.c2888952681@nixpkgs.nixlore.dev>
In-Reply-To: <407629@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#issuecomment-2888952681
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for working on this! :heart: 

> Yeah we could do a one-off effort like that, but that won't ensure that future packages will have the hook added.

would it be possible to make it a CI check? i.e. if derivation outputs contain udev rules, check if the check hook is in build inputs?

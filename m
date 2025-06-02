From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea: translation is missing for task "sync_repo_licenses"
Date: Mon, 02 Jun 2025 15:52:43 +0000
Message-ID: <413172.c2931356066@nixpkgs.nixlore.dev>
In-Reply-To: <413172@nixpkgs.nixlore.dev>
References: <413172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413172#issuecomment-2931356066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to refer to https://docs.gitea.com/administration/config-cheat-sheet#i18n-i18n specifically 

Admin is the section name under which the key is, eg https://github.com/go-gitea/gitea/blob/e8d8984f7c2c49c91bb24ac9c0d86e92a8ec795a/options/locale/locale_ja-JP.ini#L2923

The nixos test also passes. I think this is related to your config or state. Do you have many options set which could cause this?

From: "Chobbes" <Chobbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Thu, 29 Feb 2024 20:41:22 +0000
Message-ID: <282377.c1971923433@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1971923433
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think it would be really helpful to have an example of how to update existing configurations when an option is deprecated. I know what file I want added to my wireplumber config, but I don't know how to add that with the new changes because it's not just a renaming of an option.

Also, I could be mistaken, but I think the error message should say `services.pipewire.wireplumber.configPackages` instead of `services.wireplumber.configPackages`?

Also would it be possible to deprecate the option before removing the existing functionality to give people a window to migrate?

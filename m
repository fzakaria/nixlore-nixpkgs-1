From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-panel-spacer-extended: init at 1.9.0
Date: Wed, 18 Sep 2024 10:19:00 +0000
Message-ID: <335447.c2358083537@nixpkgs.nixlore.dev>
In-Reply-To: <335447@nixpkgs.nixlore.dev>
References: <335447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335447#issuecomment-2358083537
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks fine, though this could probably use something like [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook)

I don't get how this would be used for a non-binary package. This looks like it is only useful for binary packages

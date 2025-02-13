From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Documentation: systemd.tmpfiles.settings.<config-name>.<tmpfiles-type>.<path>
Date: Thu, 13 Feb 2025 19:04:25 +0000
Message-ID: <381822.c2657484249@nixpkgs.nixlore.dev>
In-Reply-To: <381822@nixpkgs.nixlore.dev>
References: <381822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381822#issuecomment-2657484249
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the default has to stay as `name`, `tmpfiles-type` is not a submodule arg. But the other change seems reasonable. You could send a PR?

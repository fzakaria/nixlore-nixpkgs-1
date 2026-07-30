From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: support other registries
Date: Thu, 30 Jul 2026 20:12:19 +0000
Message-ID: <377558.c5135786747@nixpkgs.nixlore.dev>
In-Reply-To: <377558@nixpkgs.nixlore.dev>
References: <377558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377558#issuecomment-5135786747
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, i just wanted to chime in for this issue. In our enterprise network access to static.crates.io is `complicated` to say the least but we have artifactory which works as a pass-through proxy. for local development there are ways to set the registry but for upstream packages this does not work out.

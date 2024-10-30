From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivyterm: init at 0-unstable-2024-10-23
Date: Wed, 30 Oct 2024 10:57:50 +0000
Message-ID: <350745.c2446580189@nixpkgs.nixlore.dev>
In-Reply-To: <350745@nixpkgs.nixlore.dev>
References: <350745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350745#issuecomment-2446580189
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The source hash doesn't match on Hydra, and ofBorg here complained about the same (and I confirmed locally). It's suspicious.

Indeed, sorry for missing that.
Fixed in https://github.com/NixOS/nixpkgs/pull/352350.

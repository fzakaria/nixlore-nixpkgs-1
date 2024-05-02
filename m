From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-04-22
Date: Thu, 02 May 2024 10:27:56 +0000
Message-ID: <306080.c2090124903@nixpkgs.nixlore.dev>
In-Reply-To: <306080@nixpkgs.nixlore.dev>
References: <306080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306080#issuecomment-2090124903
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried https://github.com/NixOS/nixpkgs/pull/308488 and it fixes `pydbus` but it only works with `glib` in `depsBuildBuildPropagated`, not in `depsHostHostPropagated` I would expect.

Got to run now.

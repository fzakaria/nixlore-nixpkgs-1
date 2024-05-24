From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uv: build with python builder to include python module
Date: Fri, 24 May 2024 12:32:03 +0000
Message-ID: <314183.c2129423877@nixpkgs.nixlore.dev>
In-Reply-To: <314183@nixpkgs.nixlore.dev>
References: <314183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314183#issuecomment-2129423877
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please provide a more precise context for this change (reference to an issue, documentation...) ?

The latest version of `hatch` requires `uv>=0.1.35` as a pyproject dependency: https://github.com/pypa/hatch/blob/abf787d64f1afec7f658343f10188369554bd5a6/pyproject.toml#L54

From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch from `mkYarnPackage` to `yarn{Config,Build}Hook`.
Date: Fri, 19 Jul 2024 23:38:56 +0000
Message-ID: <324246.c2240693978@nixpkgs.nixlore.dev>
In-Reply-To: <324246@nixpkgs.nixlore.dev>
References: <324246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324246#issuecomment-2240693978
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'll also need a yarnInstallHook: https://github.com/NixOS/nixpkgs/pull/328544

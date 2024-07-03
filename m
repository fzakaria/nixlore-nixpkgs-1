From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch from `mkYarnPackage` to `yarn{Config,Build}Hook`.
Date: Wed, 03 Jul 2024 08:24:06 +0000
Message-ID: <324246.c2205399522@nixpkgs.nixlore.dev>
In-Reply-To: <324246@nixpkgs.nixlore.dev>
References: <324246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324246#issuecomment-2205399522
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all your work @doronbehar !
I looked through your examples. AFAI can see I could rely on my update script and build script as it is now and not use the newly introduced hooks and everything should continue to work fine. I don't use `mkYarnPackage` anyway. However I will look into it if there is a way to use the hooks and maybe get rid of the packaged `yarn.lock` file in the future!

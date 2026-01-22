From: "jobvisser03" <jobvisser03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: az ml (azure-cli-extension ml)
Date: Thu, 22 Jan 2026 08:12:10 +0000
Message-ID: <376459.c3783089513@nixpkgs.nixlore.dev>
In-Reply-To: <376459@nixpkgs.nixlore.dev>
References: <376459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376459#issuecomment-3783089513
X-GitHub-Login: jobvisser03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen I would like to have a shot at this and continue your work, but I'm completely new to maintaining Nix packages. 

So far I:
- cloned your katexochen/nixpkgs repo 
- bumped the versions of azure-cli and ml extension in the branch `azure-cli-extensions.ml/init`
- rebased the branch on master because it was outdated

Is that the correct started point to try and debug the python errors?

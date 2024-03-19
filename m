From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `singularity` fails to run images
Date: Tue, 19 Mar 2024 22:46:09 +0000
Message-ID: <295809.c2008290441@nixpkgs.nixlore.dev>
In-Reply-To: <295809@nixpkgs.nixlore.dev>
References: <295809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295809#issuecomment-2008290441
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > nix run .#singularity exec
> 
> singularity isn't supposed to work without setuid?

Yup. The error seems to result from failure to replace all the default paths after source file hierarchy changes.

From: "MXfive" <MXfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add shell completions
Date: Tue, 15 Jul 2025 02:18:41 +0000
Message-ID: <424987.c3071672723@nixpkgs.nixlore.dev>
In-Reply-To: <424987@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987#issuecomment-3071672723
X-GitHub-Login: MXfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I investigated this further and it appears that `opencode` does not support generating completions via the command `opencode completion {bash,fish,zsh}`. Instead, running this command displays the help message, indicating that the command does not exist.
> 
> Building `opencode` with the previous changes applied confirms this, as shown by the following error:
> 
> ```
> > ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/g024g03qi8nk8si0bfd4ibfvf3mn664k-opencode-0.1.194/share/bash-completion/completions/opencode.bash' does not exist or has zero size
> ```

You're right.. I was running off the opencode-ai fork that's still on stable without realizing, that does have completions..

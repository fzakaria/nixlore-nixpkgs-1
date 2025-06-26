From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-lsp: init at 0.1.0
Date: Thu, 26 Jun 2025 04:04:35 +0000
Message-ID: <420044.c3006970168@nixpkgs.nixlore.dev>
In-Reply-To: <420044@nixpkgs.nixlore.dev>
References: <420044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420044#issuecomment-3006970168
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try adding
> 
> ```nix
> nativeInstallCheckInputs = [
>   versionCheckHook
> ];
> versionCheckProgramArg = "--version";
> doInstallCheck = true;
> ```
> 
> before `passthru` please?

Sure, I can add this. Not entirely sure what it does, though.

Also, do you want me to squash the commits here too?

From: "mcmah309" <mcmah309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama CLI Can Access Files But API Endpoint Cannot
Date: Fri, 13 Dec 2024 16:54:40 +0000
Message-ID: <364455.c2541859785@nixpkgs.nixlore.dev>
In-Reply-To: <364455@nixpkgs.nixlore.dev>
References: <364455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364455#issuecomment-2541859785
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> systemd.services.ollama.serviceConfig.ReadWritePaths = [
>     "/home/user/.ollama"
>     # other paths ...
> ];
> ```

Did the trick! Thank y'all for the help.

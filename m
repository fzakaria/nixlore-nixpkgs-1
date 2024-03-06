From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-cli: install shell completion
Date: Wed, 06 Mar 2024 02:18:57 +0000
Message-ID: <292467.c1979958138@nixpkgs.nixlore.dev>
In-Reply-To: <292467@nixpkgs.nixlore.dev>
References: <292467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292467#issuecomment-1979958138
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't the Zsh `bashcompinit` be left to the user to enable, if they want to make use of it? It should still pick up the bash completion file when enabled IIUC.

That's how it is done for other CLIs (e.g. aws, gcloud...), the completion does not work without `bashcompinit` (error with `complete command not found`). These completion function files are lazy loaded, so it only happens when the user needs it, users who do not use it will never notice them and never load `bashcompinit`

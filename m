From: "Isomorph70" <Isomorph70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fabric-ai
Date: Thu, 27 Jun 2024 13:05:47 +0000
Message-ID: <320031.c2194647155@nixpkgs.nixlore.dev>
In-Reply-To: <320031@nixpkgs.nixlore.dev>
References: <320031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320031#issuecomment-2194647155
X-GitHub-Login: Isomorph70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pbcopy and pbpaste are helper apps, the functionality can be replicated by adding these lines to 
configuration.nix

environment.interactiveShellInit = ''
  alias pbcopy='xsel --input --clipboard'
  alias pbpaste='xsel --output --clipboard'
'';

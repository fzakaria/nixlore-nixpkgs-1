From: "kampffrosch94" <kampffrosch94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install-grub.sh: line 5: mktemp: command not found
Date: Fri, 20 Oct 2023 13:16:38 +0000
Message-ID: <262266.c1772724330@nixpkgs.nixlore.dev>
In-Reply-To: <262266@nixpkgs.nixlore.dev>
References: <262266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262266#issuecomment-1772724330
X-GitHub-Login: kampffrosch94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have boot.loader.grub.extraInstallCommands set? 
I think that's where the command is not found in my case.

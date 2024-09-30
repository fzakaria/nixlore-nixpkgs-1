From: "MartiniMoe" <MartiniMoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud Memories App logging multiple errors and automatic indexing does not work
Date: Mon, 30 Sep 2024 18:46:48 +0000
Message-ID: <345267.c2383920830@nixpkgs.nixlore.dev>
In-Reply-To: <345267@nixpkgs.nixlore.dev>
References: <345267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345267#issuecomment-2383920830
X-GitHub-Login: MartiniMoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [PHP] Error: proc_open(): posix_spawn() failed: No such file or directory at /nix/store/dwsf1q72543bcv6qfswz47ax08b90fzj-nextcloud-app-memories-7.3.1/lib/Exif.php#435
> 
> This seems like some program is missing in $PATH.

Thank you! I'm sorry, I am kind of clueless here. Do you have any idea what is missing, how to add it or how to narrow the problem down somehow?

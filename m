From: "tjmcwiz" <tjmcwiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inSync produces bwrap: Can't chdir to /etc/nixos: No such file or directory
Date: Thu, 18 Jan 2024 20:03:24 +0000
Message-ID: <281798.c1899126783@nixpkgs.nixlore.dev>
In-Reply-To: <281798@nixpkgs.nixlore.dev>
References: <281798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281798#issuecomment-1899126783
X-GitHub-Login: tjmcwiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the system to make use of a flake (same configuration) avoids this error. Not sure why ..... I'm guessing this is how everyone uses the system anyway (with flakes) so this can probably be closed ....  

It now aligns with the symptoms of insync does not start #236365 ....

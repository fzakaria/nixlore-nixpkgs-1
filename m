From: "greg-compass" <greg-compass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Libsystem`: `tar -xzf $downloadedFile` fails because file has been moved to `$renamed`
Date: Fri, 22 Mar 2024 19:04:32 +0000
Message-ID: <297765.c2015737538@nixpkgs.nixlore.dev>
In-Reply-To: <297765@nixpkgs.nixlore.dev>
References: <297765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297765#issuecomment-2015737538
X-GitHub-Login: greg-compass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, my issue has been the `No such file or directory` all along. And it's fixed by altering the same line that your problem seems to be centered around. If we can fix both with one stroke, then that would be top notch!

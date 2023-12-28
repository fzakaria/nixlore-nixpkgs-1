From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: can't persistently store runner files
Date: Thu, 28 Dec 2023 23:01:04 +0000
Message-ID: <277188.c1871613186@nixpkgs.nixlore.dev>
In-Reply-To: <277188@nixpkgs.nixlore.dev>
References: <277188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277188#issuecomment-1871613186
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @thomasjm, that solved our issue!

Before opening this issue, I was only skimming at the [service.nix](https://github.com/gepbird/nixpkgs/blob/master/nixos/modules/services/continuous-integration/github-runner/service.nix) file, and none of those sandboxing options looked helpful for this issue, I didn't know about where are the other options.  
I feel like some message could be added for `serviceOverrides`, for example "Check out `man 5 systemd.exec` for more options". I'd be happy to open a PR for this if you agree.

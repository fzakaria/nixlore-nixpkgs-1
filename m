From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zsh` autocompletion for `awscli2` is unable to be autoloaded
Date: Mon, 04 Mar 2024 21:26:53 +0000
Message-ID: <275770.c1977487270@nixpkgs.nixlore.dev>
In-Reply-To: <275770@nixpkgs.nixlore.dev>
References: <275770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275770#issuecomment-1977487270
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did notice that [this _aws_zsh_completer.zsh_ file has been in use](https://github.com/NixOS/nixpkgs/pull/91655/files#diff-ab15704508491d867df5599c61e24ae6f9c3db10df33bf75b97ed82281212e12R71) since at least #91655 almost four years ago. Whether the _content_ of that file changed such that it is no longer amenable to autoloading is harder to say.

Assuming that the upstream file comes from [_aws/aws-cli_](https://github.com/aws/aws-cli), the file's content [hasn't changed for almost two years](https://github.com/aws/aws-cli/commits/develop/bin/aws_zsh_completer.sh).

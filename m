From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2-2.13.33 failing due to urllib3 2.0
Date: Wed, 20 Dec 2023 17:58:42 +0000
Message-ID: <267864.c1864902280@nixpkgs.nixlore.dev>
In-Reply-To: <267864@nixpkgs.nixlore.dev>
References: <267864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267864#issuecomment-1864902280
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a problem if you have both python packages installed via nix (which set PYTHONPATH) and the AWS CLI installed. Anyone know of a workaround for that?

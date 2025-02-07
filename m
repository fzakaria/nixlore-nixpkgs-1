From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debootstrap: unable to bootstrap, missing libmount and libselinux
Date: Fri, 07 Feb 2025 08:23:46 +0000
Message-ID: <376458.c2642233423@nixpkgs.nixlore.dev>
In-Reply-To: <376458@nixpkgs.nixlore.dev>
References: <376458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376458#issuecomment-2642233423
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked like a charm, didn't found that the `util-linux` was the package for this, thanks.
I'm gonna create a PR to fix this as soon as I get the time

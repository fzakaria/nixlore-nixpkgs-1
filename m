From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixops: update the PrettyTable package pin to accomodate the currently available version
Date: Mon, 22 Jan 2024 16:50:21 +0000
Message-ID: <281879.c1904406879@nixpkgs.nixlore.dev>
In-Reply-To: <281879@nixpkgs.nixlore.dev>
References: <281879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281879#issuecomment-1904406879
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datafoo, there are, unfortunately, multiple problems with `nixops_unstable` -- indeed `hetznercloud` remains broken.

This is why I explicitly said:

> This allows a plugin-less `nixops_unstable` to be built on master

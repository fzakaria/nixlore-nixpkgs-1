From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add openssh as input and fix path to the ssh(1) executable
Date: Tue, 30 Apr 2024 05:24:53 +0000
Message-ID: <297154.c2084406253@nixpkgs.nixlore.dev>
In-Reply-To: <297154@nixpkgs.nixlore.dev>
References: <297154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297154#issuecomment-2084406253
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The disadvantage of this approach is, creating unneeded explicit dependency between ssh, and got, 

use a Boolean flag, `sshSupport ? false`, that will control if SSH dependency will be bundled or not.
The attribute `ssh` can have any default you desire.

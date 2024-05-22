From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/ec2-metadata-fetcher: decompress EC2 user data if compressed
Date: Wed, 22 May 2024 17:05:51 +0000
Message-ID: <290346.c2125343857@nixpkgs.nixlore.dev>
In-Reply-To: <290346@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346#issuecomment-2125343857
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a note in the release notes would suffice  as well.

Most tools handling user-data (like `cloud-init`)  just talk to the metadata sever directly

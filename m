From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container toolbox not running
Date: Tue, 24 Sep 2024 22:49:41 +0000
Message-ID: <327654.c2372520786@nixpkgs.nixlore.dev>
In-Reply-To: <327654@nixpkgs.nixlore.dev>
References: <327654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327654#issuecomment-2372520786
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to create a container with

```toolbox create -i quay.io/toolbx/ubuntu-toolbox:22.04```

Resolving the image name with the --distro option is fixed in newer versions.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salesforce-cli: init at 2.17.14
Date: Tue, 09 Jan 2024 21:14:19 +0000
Message-ID: <271133.c1883802184@nixpkgs.nixlore.dev>
In-Reply-To: <271133@nixpkgs.nixlore.dev>
References: <271133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271133#issuecomment-1883802184
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately `mkYarnPackage` is unable to prune devDependencies and using it yield a closure of 1.2 GB in size, while with the current method is about 460 MB.

You can do so manually by running the appropriate command in `preInstall` or similar.

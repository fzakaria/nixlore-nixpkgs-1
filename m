From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: add support for repeating settings
Date: Fri, 14 Mar 2025 16:41:05 +0000
Message-ID: <389826.c2725212136@nixpkgs.nixlore.dev>
In-Reply-To: <389826@nixpkgs.nixlore.dev>
References: <389826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389826#issuecomment-2725212136
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't document features that we don't use. You can add support to the repart image builder to add the `--generate-fstab` option to the image builder. We don't do that yet right now. And it would have to deal with the fact that it conflicts with the `fileSystems` module. Maybe an assertion. We could then document this in the PR that adds support.
> 
> I didn't even know `--generate-fstab` was a thing until now hehe

Oh, I guess we both learned something new today ^^

Adding an assertion sounds like a good idea, that way, whoever is trying to use it gets notified right away.

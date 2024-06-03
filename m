From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: init at 0.25.1
Date: Mon, 03 Jun 2024 06:30:08 +0000
Message-ID: <316452.r2092889656@nixpkgs.nixlore.dev>
In-Reply-To: <316452@nixpkgs.nixlore.dev>
References: <316452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316452#pullrequestreview-2092889656
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the current state of thing is wrong. It is not possible that the same linux binary works on x86 and aarch64.

By looking further, I notice that upstream publish a binary for each platforms, and also MacOS !

I think the current state of thing is wrong. It is not possible that the same linux binary works on x86 and aarch64.

By looking further, I notice that upstream publish a binary for each platforms, and also MacOS !

![image](https://github.com/NixOS/nixpkgs/assets/252042/bcaf4e11-6d71-43e8-a20d-bbf2b671b6d5)

Therefore, I will kindly ask you to make the changes so that it is available for all the platforms.

Here's an example on how you could do that: https://github.com/NixOS/nixpkgs/blob/518daacfe2ee732432b4a7dac19b72eda037d44d/pkgs/applications/networking/cluster/lens/default.nix#L11

Let me know if you need some help.

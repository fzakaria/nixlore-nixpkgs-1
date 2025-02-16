From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Sun, 16 Feb 2025 11:43:14 +0000
Message-ID: <373576.c2661392336@nixpkgs.nixlore.dev>
In-Reply-To: <373576@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#issuecomment-2661392336
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to incorporate these changes into other *arr apps [...}

I wonder if it would be worthwile to have these modules all under a common configuration, and just have a function that generates the options modules, similar to how Linux kernels are all generated from the same basic config. It otherwise seems like it might be a lot of repetition.

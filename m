From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Fri, 15 Dec 2023 08:07:32 +0000
Message-ID: <272534.c1857450264@nixpkgs.nixlore.dev>
In-Reply-To: <272534@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#issuecomment-1857450264
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also started one version with a Python script, where I convert the lists to attrs on import and convert them back to lists when generating the configs, so that the default configs in lists can be overridden.

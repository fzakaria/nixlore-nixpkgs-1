From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: init at 5.0.12
Date: Thu, 04 Apr 2024 07:47:47 +0000
Message-ID: <299451.c2036430523@nixpkgs.nixlore.dev>
In-Reply-To: <299451@nixpkgs.nixlore.dev>
References: <299451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299451#issuecomment-2036430523
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> reason for not building from source?

The build is currently complicated using docker and other static binaries but it could change in the future

> also, if you are going to include a prebuilt binary, please set [`meta.sourceProvenance`](https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance) appropriately.

Thanks I've applied the option

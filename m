From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lilv`: `lilvmm.hpp` not including `lilv.h`
Date: Fri, 15 Nov 2024 03:56:48 +0000
Message-ID: <356061.c2477902919@nixpkgs.nixlore.dev>
In-Reply-To: <356061@nixpkgs.nixlore.dev>
References: <356061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356061#issuecomment-2477902919
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Usually you really don't want to install libraries in your global environment

Right, I forgot that too

I didn't get it working tho, I tried adding `pkg-config` to both `buildInputs` and `nativeBuildInputs` and it didn't work :(

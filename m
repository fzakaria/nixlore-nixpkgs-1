From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch: 1.6.9 -> 1.7.0.0
Date: Wed, 04 Jun 2025 13:15:39 +0000
Message-ID: <412616.c2940003755@nixpkgs.nixlore.dev>
In-Reply-To: <412616@nixpkgs.nixlore.dev>
References: <412616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412616#issuecomment-2940003755
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, i bisected upstream. https://github.com/evilsocket/opensnitch/commit/ffb76683aa804e7052013dbab7132a31239a09dc is the commit that broke it - but i don't yet understand why. After all, in theory the module should support the module path stuff.

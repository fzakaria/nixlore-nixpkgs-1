From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot_4-mono : dotnet-sdk_6 is EOL (marked insecure)
Date: Wed, 18 Dec 2024 00:05:12 +0000
Message-ID: <365975.c2549945259@nixpkgs.nixlore.dev>
In-Reply-To: <365975@nixpkgs.nixlore.dev>
References: <365975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365975#issuecomment-2549945259
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has done the upgrade to net8.0 in  https://github.com/godotengine/godot/commit/fb8553e4d763543ac2aad380189c5d98011269a4.

It looks quite complicated to backport, so we could either wait for an upstream release, or potentially add a bleeding edge derivation?

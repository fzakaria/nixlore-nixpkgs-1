From: "raulsntos" <raulsntos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot_4-mono : dotnet-sdk_6 is EOL (marked insecure)
Date: Sat, 21 Dec 2024 04:16:41 +0000
Message-ID: <365975.c2557988445@nixpkgs.nixlore.dev>
In-Reply-To: <365975@nixpkgs.nixlore.dev>
References: <365975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365975#issuecomment-2557988445
X-GitHub-Login: raulsntos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very familiar with NixOS, but we've been building official releases of Godot with the .NET 8 SDK since [4.3](https://github.com/godotengine/build-containers/pull/139). The linked commit (https://github.com/godotengine/godot/commit/fb8553e4d763543ac2aad380189c5d98011269a4) only upgrades the TFM of our packages to `net8.0`, but you should be able to build packages targeting an older TFM with a newer SDK.

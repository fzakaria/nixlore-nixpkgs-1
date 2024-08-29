From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.21.0 -> 7.22.0, beta: 7.19.0-beta.1 -> 7.23.0-beta.1
Date: Thu, 29 Aug 2024 04:06:24 +0000
Message-ID: <338087.c2316672821@nixpkgs.nixlore.dev>
In-Reply-To: <338087@nixpkgs.nixlore.dev>
References: <338087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338087#issuecomment-2316672821
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a little concerned about the AArch64 version lagging – would you be able to bump that here too and let ofborg test the build?

(i guess part of the problem is that it needs `aarch64-linux` to even calculate the hash… maybe I should work on the source build.)

From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eddie: init at 2.24.4
Date: Fri, 06 Dec 2024 20:29:46 +0000
Message-ID: <332532.c2524100624@nixpkgs.nixlore.dev>
In-Reply-To: <332532@nixpkgs.nixlore.dev>
References: <332532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332532#issuecomment-2524100624
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `msbuild` package currently uses `dotnetCorePackages.sdk_6_0` that has been recently marked as insecure.

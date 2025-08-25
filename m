From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vintagestory depends on insecure package dotnet-runtime-wrapped-7.0.20
Date: Mon, 25 Aug 2025 19:44:39 +0000
Message-ID: <360384.c3221526202@nixpkgs.nixlore.dev>
In-Reply-To: <360384@nixpkgs.nixlore.dev>
References: <360384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360384#issuecomment-3221526202
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The insecure package warning is fixed by switching to a RC in https://github.com/NixOS/nixpkgs/pull/436539

From: "MikaelElkiaer" <MikaelElkiaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-{sdk,runtime,aspnetcore}_{6,7}: mark as EOL
Date: Tue, 03 Dec 2024 08:12:27 +0000
Message-ID: <358533.c2513821266@nixpkgs.nixlore.dev>
In-Reply-To: <358533@nixpkgs.nixlore.dev>
References: <358533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358533#issuecomment-2513821266
X-GitHub-Login: MikaelElkiaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are supposed to apply the environment variable and run the command with `--impure`, not insecure.

That was a typo, I was using `--impure`.
But, I need to do this going forward then, because even once I've removed 6.0 SDK, I still need to allow insecure/impure for 8.0 and 9.0 SDK installs.

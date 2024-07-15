From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet: fetchDeps now requires project files, breaking azure-functions-core-tools
Date: Mon, 15 Jul 2024 22:19:29 +0000
Message-ID: <327489.c2229533468@nixpkgs.nixlore.dev>
In-Reply-To: <327489@nixpkgs.nixlore.dev>
References: <327489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327489#issuecomment-2229533468
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤦 I even checked the implementation of `lib.escapeShellArg` and discovered that it's secretly a function `'a -> string` rather than `string -> string` as documented, and didn't make the connection. I clearly need to go to sleep.

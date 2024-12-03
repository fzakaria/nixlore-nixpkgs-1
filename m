From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-{sdk,runtime,aspnetcore}_{6,7}: mark as EOL
Date: Tue, 03 Dec 2024 13:47:37 +0000
Message-ID: <358533.c2514604199@nixpkgs.nixlore.dev>
In-Reply-To: <358533@nixpkgs.nixlore.dev>
References: <358533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358533#issuecomment-2514604199
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance you can get a full trace (`--show-trace`) of the evaluation error?  It sounds like something else in your environment is using the insecure SDKs.

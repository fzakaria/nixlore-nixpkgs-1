From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vrcx: Build from source
Date: Sun, 27 Apr 2025 14:56:26 +0000
Message-ID: <402174.c2833498182@nixpkgs.nixlore.dev>
In-Reply-To: <402174@nixpkgs.nixlore.dev>
References: <402174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402174#issuecomment-2833498182
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add this to the makeWrapper call to add dotnet to the PATH
```nix
--prefix PATH : ${lib.makeBinPath [ dotnet-runtime_9 ]}
```

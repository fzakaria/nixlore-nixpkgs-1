From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.4.3 -> 7.5.3 and use non-EOL dotnet
Date: Sun, 13 Apr 2025 07:12:35 +0000
Message-ID: <378332.c2799835471@nixpkgs.nixlore.dev>
In-Reply-To: <378332@nixpkgs.nixlore.dev>
References: <378332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378332#issuecomment-2799835471
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like updating to the latest would require some combination of .NET versions, but I think this is fine for now; at least it allows installing naps2 from nixpkgs without using EOL stuff.

I agree, it's best to only fix the EOL warning in this PR if updating to a new version is not trivial

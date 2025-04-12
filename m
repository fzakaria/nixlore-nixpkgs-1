From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.4.3 -> 7.5.3 and use non-EOL dotnet
Date: Sat, 12 Apr 2025 12:29:54 +0000
Message-ID: <378332.c2798813827@nixpkgs.nixlore.dev>
In-Reply-To: <378332@nixpkgs.nixlore.dev>
References: <378332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378332#issuecomment-2798813827
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved the merge conflict. This is still version 7.5.3, the last version of naps2 before version 8. Looks like updating to the latest would require some combination of .NET versions, but I think this is fine for now; at least it allows installing naps2 from nixpkgs without using EOL stuff.

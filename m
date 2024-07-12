From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Fri, 12 Jul 2024 23:51:34 +0000
Message-ID: <326345.c2226540132@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2226540132
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dotnet nuget verify` is using a frankly hilarious amount of CPU when I put it immediately before the "strip the signature file" operation. I imagine it'll also fail to verify in a sandboxed environment. Think it's OK to just skip any signature verification?

From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule doesn't support paths with spaces in them.
Date: Sun, 17 Mar 2024 10:29:09 +0000
Message-ID: <296467.c2002398184@nixpkgs.nixlore.dev>
In-Reply-To: <296467@nixpkgs.nixlore.dev>
References: <296467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296467#issuecomment-2002398184
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you still have what you tried so far? I'll give it a go.

This is what I could come up with: https://github.com/TomaSajt/nixpkgs/tree/dotnet-space
Perhaps the passing of the escaped list could be done in a different way.
I tested this by trying to build this hello world project https://github.com/TomaSajt/dotnet-space-test/
but got some errors, and I could figure out where they came from

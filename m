From: "honzakostejn" <honzakostejn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-dotnettools.csharp: debugging does not start in vscode for dotnet console application
Date: Tue, 29 Apr 2025 06:20:07 +0000
Message-ID: <398984.c2837607249@nixpkgs.nixlore.dev>
In-Reply-To: <398984@nixpkgs.nixlore.dev>
References: <398984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398984#issuecomment-2837607249
X-GitHub-Login: honzakostejn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to do some troubleshooting and I'm certain the issue is in the patching. Reverting back to the older revision's patchelf fixes the issue on the latest extension version.

I'll further investigate why the autoPatchelf breaks it.

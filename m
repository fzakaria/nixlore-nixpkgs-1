From: "honzakostejn" <honzakostejn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-dotnettools.csharp: debugging does not start in vscode for dotnet console application
Date: Thu, 01 May 2025 20:26:28 +0000
Message-ID: <398984.c2845697638@nixpkgs.nixlore.dev>
In-Reply-To: <398984@nixpkgs.nixlore.dev>
References: <398984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398984#issuecomment-2845697638
X-GitHub-Login: honzakostejn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the issue is that the autoPatchElfHook doesn't add ICU and OpenSSL libraries to the binaries. Once those are added, it works again. I'll read a bit more about this topic and then I can prepare a PR.

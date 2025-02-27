From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setools: refactor
Date: Thu, 27 Feb 2025 21:04:18 +0000
Message-ID: <383882.c2689108276@nixpkgs.nixlore.dev>
In-Reply-To: <383882@nixpkgs.nixlore.dev>
References: <383882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383882#issuecomment-2689108276
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That warning is from libsepol

Very strange, it shouldn't because libsepol doesn't exactly have a main program. I'm checking the PR out and gonna see if I can grab a stack trace. Hopefully that gives us some answers. I grepped nixpkgs itself and didn't find anything obvious which would cause this issue.

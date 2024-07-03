From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix PublishAOT failing on .NET7 and above
Date: Wed, 03 Jul 2024 15:59:57 +0000
Message-ID: <306161.c2206681159@nixpkgs.nixlore.dev>
In-Reply-To: <306161@nixpkgs.nixlore.dev>
References: <306161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306161#issuecomment-2206681159
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been working on and off on AOT support.  Current progress is here: https://github.com/corngood/nixpkgs/commits/dotnet-aot

It's working fine on linux, but I'm still trying to sort out some toolchain stuff on darwin...

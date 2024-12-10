From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] kryptor: .NET 6 -> 8
Date: Tue, 10 Dec 2024 13:32:22 +0000
Message-ID: <363917.c2531649573@nixpkgs.nixlore.dev>
In-Reply-To: <363917@nixpkgs.nixlore.dev>
References: <363917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363917#issuecomment-2531649573
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird are you okay with backporting this? I can't see a reason not to.

Yes, it doesn't have any breaking changes, and since https://github.com/NixOS/nixpkgs/pull/358533 was backported, this package is "broken" on stable.

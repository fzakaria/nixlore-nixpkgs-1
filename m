From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_7: mark as insecure due to support ending
Date: Thu, 11 Jul 2024 15:23:21 +0000
Message-ID: <326218.c2223235909@nixpkgs.nixlore.dev>
In-Reply-To: <326218@nixpkgs.nixlore.dev>
References: <326218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326218#issuecomment-2223235909
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we didn't mark 3.1 as insecure prior to removal. See #222422 for the eventual removal.

I created #326335 to track the individual packages for .NET 7.

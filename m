From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_7: mark as insecure due to support ending
Date: Thu, 11 Jul 2024 10:52:39 +0000
Message-ID: <326218.c2222620810@nixpkgs.nixlore.dev>
In-Reply-To: <326218@nixpkgs.nixlore.dev>
References: <326218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326218#issuecomment-2222620810
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JamieMagee do you think we should mark it insecure immediately, wait until the dependencies are removed, or do neither and just remove it like 3.1?

I was thinking I could make a tracking issue for the dependencies by replacing all uses with .net 8.  That should show what's actually broken, and ping the relevant people.  Do you think that's a good idea?

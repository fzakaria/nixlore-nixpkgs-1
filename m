From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_9: init at 9.0.0-preview.1
Date: Fri, 08 Mar 2024 17:33:53 +0000
Message-ID: <290636.c1986121817@nixpkgs.nixlore.dev>
In-Reply-To: <290636@nixpkgs.nixlore.dev>
References: <290636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290636#issuecomment-1986121817
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I think it's good.  It's just new packages again, so pretty low risk.

There's a problem with building dotnet_8 on x86_64-darwin (#294088), which will likely happen to this one as well, but there's no reason to hold this up.

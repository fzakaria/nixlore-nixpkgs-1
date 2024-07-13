From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kryptor: init at 4.1.0
Date: Sat, 13 Jul 2024 03:09:59 +0000
Message-ID: <326334.c2226736997@nixpkgs.nixlore.dev>
In-Reply-To: <326334@nixpkgs.nixlore.dev>
References: <326334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326334#issuecomment-2226736997
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About using this as a nuget package, I think most people will use the fetch-deps script which currently doesn't check for the package being in nixpkgs, so I don't see much of a point to it.

I'd like to get to the point where more packages are built in nixpkgs, rather than pulled from nuget, but you're right that it's generally done that way now.

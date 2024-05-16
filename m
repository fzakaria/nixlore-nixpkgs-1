From: "nmittler" <nmittler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.2 -> 0.15.3
Date: Thu, 16 May 2024 21:58:47 +0000
Message-ID: <312273.c2116273810@nixpkgs.nixlore.dev>
In-Reply-To: <312273@nixpkgs.nixlore.dev>
References: <312273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312273#issuecomment-2116273810
X-GitHub-Login: nmittler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little confused by the errors. This release removed the `go` vendor directory in favor of go modules, but the error is complaining about the content of the vendor directory. Is there a way to see the command is being run?

Maybe this is because `vendorHash = null`?  Should this be set to something else when using go modules?

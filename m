From: "brettmc" <brettmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: phpExtensions.opentelemetry 1.0.2 on MacOS Sonoma
Date: Sun, 28 Apr 2024 11:55:26 +0000
Message-ID: <304809.c2081449511@nixpkgs.nixlore.dev>
In-Reply-To: <304809@nixpkgs.nixlore.dev>
References: <304809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304809#issuecomment-2081449511
X-GitHub-Login: brettmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info, I've since added macos to our builds, and it successfully revealed the issue reported here. There should be a new version in the coming days, and hopefully this will be the last macos incompatibility that makes it out into the wild.

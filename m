From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: Biometric login not supported
Date: Thu, 18 Dec 2025 19:45:03 +0000
Message-ID: <371479.c3671961343@nixpkgs.nixlore.dev>
In-Reply-To: <371479@nixpkgs.nixlore.dev>
References: <371479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371479#issuecomment-3671961343
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t use this functionality, but afaik the patch is just so it doesn’t incorrectly try to do the automatic setup (that doesn’t work). Manual setup is still required, but I believe it’s a system thing not a package thing.

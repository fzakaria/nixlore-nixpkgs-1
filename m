From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: link git-credential-osxkeychain into standard path
Date: Wed, 08 Jan 2025 05:21:27 +0000
Message-ID: <372028.c2576777916@nixpkgs.nixlore.dev>
In-Reply-To: <372028@nixpkgs.nixlore.dev>
References: <372028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372028#issuecomment-2576777916
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this should probably go to staging? Don’t know if it makes sense to disable osxkeychainSupport in gitMinimal…it doesn’t increase closure size, just the probability of a (future) mass rebuild somewhat.

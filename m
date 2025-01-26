From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: link git-credential-osxkeychain into standard path
Date: Sun, 26 Jan 2025 13:21:07 +0000
Message-ID: <372028.c2614417075@nixpkgs.nixlore.dev>
In-Reply-To: <372028@nixpkgs.nixlore.dev>
References: <372028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372028#issuecomment-2614417075
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-targeted to (latest) staging due to darwin mass-rebuild. Added commit to disable osxkeychainSupport in gitMinimal to minimize future mass-rebuilds.

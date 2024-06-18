From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.idea-community
Date: Tue, 18 Jun 2024 13:49:56 +0000
Message-ID: <320782.c2176156083@nixpkgs.nixlore.dev>
In-Reply-To: <320782@nixpkgs.nixlore.dev>
References: <320782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320782#issuecomment-2176156083
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should just wait and see whether 2024.02 also has the same problem (that should be around the corner, see https://www.jetbrains.com/idea/download)

For now rolling back to 88bb8a438bb8 to get unstuck.

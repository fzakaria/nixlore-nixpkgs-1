From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kavita: package update missing db migrations
Date: Sat, 30 Mar 2024 08:23:43 +0000
Message-ID: <299964.c2027968273@nixpkgs.nixlore.dev>
In-Reply-To: <299964@nixpkgs.nixlore.dev>
References: <299964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299964#issuecomment-2027968273
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, did not realize migrations didn't work. A bit confused as to how we would go around solving this in nixpkgs. No matter what we do, it seems like it would require manual intervention by the user when choosing the correct upgrade path.

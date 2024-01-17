From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb-4_4
Date: Wed, 17 Jan 2024 01:57:50 +0000
Message-ID: <281416.c1894810823@nixpkgs.nixlore.dev>
In-Reply-To: <281416@nixpkgs.nixlore.dev>
References: <281416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281416#issuecomment-1894810823
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My gut feeling is that giving it some new, relatively standard libraries is less brittle than trying to override the modules setting and keep track of how that evolves.

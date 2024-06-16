From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LASzip{,2}: rename to laszip{,_2}
Date: Sun, 16 Jun 2024 21:05:10 +0000
Message-ID: <320290.c2171883051@nixpkgs.nixlore.dev>
In-Reply-To: <320290@nixpkgs.nixlore.dev>
References: <320290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320290#issuecomment-2171883051
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do `inherit (pkgs) cmake ninja laszip;` here.

https://github.com/NixOS/nixpkgs/blob/66540e5f9e118cd0ceb0498cc12e15c3fb0c1ab0/pkgs/top-level/python-packages.nix#L6534-L6536

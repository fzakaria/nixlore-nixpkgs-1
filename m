From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Tue, 23 Jan 2024 11:56:10 +0000
Message-ID: <280279.r1838425908@nixpkgs.nixlore.dev>
In-Reply-To: <280279@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#pullrequestreview-1838425908
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you very much for your effort @rollf .

I requested some changes. My biggest concern is whether we should build GDAL with java by default or not.

Also, please remove trailing dot (`.`) from the commit message and don't use capital letters in change description if not needed (suggested commit message should be something like `gdal: add java bindings`).

@thoughtpolice , as the main author of `gdalMinimal` would you mind to review this PR ?

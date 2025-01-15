From: "aqxa1" <aqxa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsdkv4: init at 1.3.2
Date: Wed, 15 Jan 2025 12:32:59 +0000
Message-ID: <307384.c2592698043@nixpkgs.nixlore.dev>
In-Reply-To: <307384@nixpkgs.nixlore.dev>
References: <307384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307384#issuecomment-2592698043
X-GitHub-Login: aqxa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the RSDKModding repo version at least, you can set `BASE_PATH` as an environment variable to `make` which will change the directory that it expects files to be in which may make this a bit easier (I couldn't get it to work with the `cmake` build system though).

My hacky local solution was to point `BASE_PATH` to a directory in $HOME which was hardcoded with a full path but that's not ideal of course.

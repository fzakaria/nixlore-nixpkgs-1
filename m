From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.20 -> 1.8.6
Date: Fri, 03 Jan 2025 04:53:20 +0000
Message-ID: <369304.c2568691872@nixpkgs.nixlore.dev>
In-Reply-To: <369304@nixpkgs.nixlore.dev>
References: <369304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369304#issuecomment-2568691872
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `builtins.substring 0 5 version`

Is there a way to get it the directory from the `$src` variable. The `$src` variable just has the tar.gz file ending extra. 

I was trying this https://stackoverflow.com/a/125340. but the special characters were causing some issues while quoting inside nix(even after escaping them)

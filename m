From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: update to 2024-03-10 and enabled tests
Date: Thu, 16 May 2024 21:07:11 +0000
Message-ID: <294911.c2116184969@nixpkgs.nixlore.dev>
In-Reply-To: <294911@nixpkgs.nixlore.dev>
References: <294911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294911#issuecomment-2116184969
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you could downgrade `doCheck = true;` to `doCheck = ! stdenv.isDarwin;` if pure software rendering is harder to get on Darwin.

From: "nrakochy" <nrakochy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nginx
Date: Sun, 13 Oct 2024 20:44:47 +0000
Message-ID: <347946.c2409118944@nixpkgs.nixlore.dev>
In-Reply-To: <347946@nixpkgs.nixlore.dev>
References: <347946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347946#issuecomment-2409118944
X-GitHub-Login: nrakochy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added that step to make repro as simple as possible. 

The actual usage I have is adding nginx as a build input in my flake using nixpkgs.

Why is Perl a hard dependency of nginx?

From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wezterm rendering is broken in master
Date: Thu, 09 Jan 2025 20:11:04 +0000
Message-ID: <336069.c2581162248@nixpkgs.nixlore.dev>
In-Reply-To: <336069@nixpkgs.nixlore.dev>
References: <336069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336069#issuecomment-2581162248
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue until I ran 
```console
# fc-cache -rf
```
which makes me think that this is probably a duplicate of NixOS/nixpkgs#57780.

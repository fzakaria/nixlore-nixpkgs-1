From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Sat, 19 Oct 2024 21:16:36 +0000
Message-ID: <348149.c2424214779@nixpkgs.nixlore.dev>
In-Reply-To: <348149@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#issuecomment-2424214779
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed changes that address most of your comments.

I was wary runnging a python script in a fixed output derivation because it could leave .pyc files but apparently this is not the case.

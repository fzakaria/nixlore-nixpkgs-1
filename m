From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: fix links to directories
Date: Sun, 28 Jan 2024 03:19:37 +0000
Message-ID: <283110.c1913431019@nixpkgs.nixlore.dev>
In-Reply-To: <283110@nixpkgs.nixlore.dev>
References: <283110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283110#issuecomment-1913431019
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no easy fix other than reversing the logic to check for directories instead.

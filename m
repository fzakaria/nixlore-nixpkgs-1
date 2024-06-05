From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: Make it more intuitive to disable mlimgloader
Date: Wed, 05 Jun 2024 06:36:24 +0000
Message-ID: <316949.c2148992632@nixpkgs.nixlore.dev>
In-Reply-To: <316949@nixpkgs.nixlore.dev>
References: <316949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316949#issuecomment-2148992632
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for notifying of the failure @Atemu . I removed the commit that adds upstream's patch. Now I tested it locally and both `mlterm{,-wayland}` build. Probably that `postConfigure = "exit 1"` was an attempt from the past to debug the failure quoted above..

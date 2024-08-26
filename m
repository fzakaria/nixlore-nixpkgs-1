From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: fix rclone cmount option
Date: Mon, 26 Aug 2024 13:28:50 +0000
Message-ID: <337243.c2310220569@nixpkgs.nixlore.dev>
In-Reply-To: <337243@nixpkgs.nixlore.dev>
References: <337243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337243#issuecomment-2310220569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try dropping LD_LIBRARY_PATH?

I hope that cgo is already tracking the library correctly.

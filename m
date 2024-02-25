From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datafusion: 25.0.0 -> 35.0.0
Date: Sun, 25 Feb 2024 05:26:48 +0000
Message-ID: <289323.c1962818914@nixpkgs.nixlore.dev>
In-Reply-To: <289323@nixpkgs.nixlore.dev>
References: <289323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289323#issuecomment-1962818914
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build  python311Packages.datafusion python311Packages.datafusion.passthru.tests

ofborg will not kick off test builds with `python3Packages.datafusion:` in the commit message. need to use `python311Packages.datafusion:`  or `python312Packages.datafusion:`  or manually trigger them as i did above.

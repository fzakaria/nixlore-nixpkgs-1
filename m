From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LANraragi: "Read-only file system" when generating thumbnails
Date: Tue, 27 Aug 2024 13:12:06 +0000
Message-ID: <337669.c2312526311@nixpkgs.nixlore.dev>
In-Reply-To: <337669@nixpkgs.nixlore.dev>
References: <337669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337669#issuecomment-2312526311
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, this looks like a regression that happened between `0.9.0` and `0.9.10`. (`0.9.21` still has the same issue)

I'm not getting the error messages, however I also noticed that the thumbnails weren't generating.

As mentioned above, I'd appreciate any error logs you can provide.

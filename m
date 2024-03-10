From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sun, 10 Mar 2024 15:41:40 +0000
Message-ID: <284010.c1987272713@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1987272713
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So upstream is:
* renaming `Zed` to `zed-stable`
* renaming `cli` to `cli-stable`
* aliasing `zed` to `cli-stable`

And the desktop file should be referring to the `zed-stable` binary (I think, but I haven't found the file or its template). I think doing the same would be reasonable enough for us.

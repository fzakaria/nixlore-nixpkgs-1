From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Sun, 19 Jan 2025 09:45:19 +0000
Message-ID: <345652.c2600783398@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-2600783398
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, actually I was able to improve everything a lot today. I started implementing a simple service for it and noticed that the package was still missing runtime dependencies. Also, the package should now be prepared to run with a different user than root due to patching out the root permission check.

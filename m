From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sun, 25 Feb 2024 15:31:14 +0000
Message-ID: <284010.c1962975648@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1962975648
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: `LD_LIBRARY_PATH`, IIRC there is also `addOpenGLRunpath` or somesuch specifically for getting graphics drivers to work via RPATH patching, which would be preferred over `LD_LIBRARY_PATH` but I'm not familiar enough with that.

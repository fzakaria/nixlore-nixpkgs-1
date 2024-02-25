From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Sun, 25 Feb 2024 16:32:40 +0000
Message-ID: <262107.c1962992680@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1962992680
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think aarch64-darwin ofborg is going through a bit of a rough patch. I opened another patch around the same time and its aarch64-darwin run has been queued for 1½ day now.

I didn't change anything on aarch64-darwin since it last passed and it was the most stable platform to begin with so I'm confident it's ok. Worst case we can disable it again if it goes wrong on hydra.

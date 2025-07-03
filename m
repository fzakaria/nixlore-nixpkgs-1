From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "code-cursor: use chromium's inbuilt x11wayland renderer by default"
Date: Thu, 03 Jul 2025 11:35:21 +0000
Message-ID: <406148.c3031938881@nixpkgs.nixlore.dev>
In-Reply-To: <406148@nixpkgs.nixlore.dev>
References: <406148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406148#issuecomment-3031938881
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I didn't look at it carefully enough. I updated my comment above to make the wrapper happen in the last stage of the build, so that it's the outer wrapper.

From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invoiceplane: Build from source
Date: Sun, 10 Nov 2024 12:57:11 +0000
Message-ID: <353783.c2466725292@nixpkgs.nixlore.dev>
In-Reply-To: <353783@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783#issuecomment-2466725292
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teutat3s Just noticed that I had to add "grunt build" command (it doesn't get executed automatically as a post build script of package.json) and this requires to build the node-sass dependency. Please check if this approach is correct. It compiles the assets correctly now

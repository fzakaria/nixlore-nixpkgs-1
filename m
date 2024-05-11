From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: fails to start at aarch64-linux
Date: Sat, 11 May 2024 20:06:27 +0000
Message-ID: <295363.c2106007217@nixpkgs.nixlore.dev>
In-Reply-To: <295363@nixpkgs.nixlore.dev>
References: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2106007217
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj I'm not able to run the current test as is on my mac because of #304580.  I suspect that removal of some or all of the `extraFlags` would trigger it.

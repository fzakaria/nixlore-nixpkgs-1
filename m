From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hishtory: 0.215 -> 0.266
Date: Sat, 20 Jan 2024 08:30:49 +0000
Message-ID: <277640.c1901949011@nixpkgs.nixlore.dev>
In-Reply-To: <277640@nixpkgs.nixlore.dev>
References: <277640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277640#issuecomment-1901949011
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@queeup this was never backported to 23.11

there are too many changes to safely say that there were not breaking changes for it to qualify to backport

you can always access it from nixpkgs-unstable, we can also look further to see if passes backport criteria

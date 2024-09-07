From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: Enable vid-stab by default
Date: Sat, 07 Sep 2024 23:58:44 +0000
Message-ID: <340304.c2336485321@nixpkgs.nixlore.dev>
In-Reply-To: <340304@nixpkgs.nixlore.dev>
References: <340304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340304#issuecomment-2336485321
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Headless vs. small only matters when we're talking about components such as SDL or X11 that only make sense in a headed system.

Could you amend the commit message with the closure size diff?

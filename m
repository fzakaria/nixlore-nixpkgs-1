From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup script fails with '$'\r': command not found' error, preventing package builds
Date: Sat, 07 Sep 2024 02:08:25 +0000
Message-ID: <339726.c2335001541@nixpkgs.nixlore.dev>
In-Reply-To: <339726@nixpkgs.nixlore.dev>
References: <339726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339726#issuecomment-2335001541
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The error occurs specifically on line 1579, which is:
eval "${!curPhase:-$curPhase}"

This indicates there's a problem in your phases. Closing this but you can get support in other channels.

From: "jude" <jude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonRelaxDepsHook interferes with one-line postBuild
Date: Thu, 03 Apr 2025 19:15:40 +0000
Message-ID: <395297.c2776708223@nixpkgs.nixlore.dev>
In-Reply-To: <395297@nixpkgs.nixlore.dev>
References: <395297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395297#issuecomment-2776708223
X-GitHub-Login: jude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another, possibly cleaner approach would be to change that final line to ```postBuild="pythonRelaxDepsHook; "+ postBuild```.

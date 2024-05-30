From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains Rider profiler fails to start
Date: Thu, 30 May 2024 07:27:15 +0000
Message-ID: <304769.c2138857796@nixpkgs.nixlore.dev>
In-Reply-To: <304769@nixpkgs.nixlore.dev>
References: <304769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304769#issuecomment-2138857796
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anpin Did you ever get around the issue with `Size should be >= (1,1)` when you try to activate the profiler on a project?

It is reported as this issue on Youtrack: https://youtrack.jetbrains.com/issue/DMRY-10986/Size-should-be-11-Parameter-name-size-EXCEPTION-1-2-ArgumentException-Message-Size-should-be-11-ExceptionPath however I'm not sure if it's caused by Nix or by Rider doing something strange

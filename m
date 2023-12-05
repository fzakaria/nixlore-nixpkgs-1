From: "asmir-abdulahovic" <asmir-abdulahovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stm32cubemx: Can't initiate JxBrowser engine
Date: Tue, 05 Dec 2023 21:31:03 +0000
Message-ID: <272342.c1841642752@nixpkgs.nixlore.dev>
In-Reply-To: <272342@nixpkgs.nixlore.dev>
References: <272342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272342#issuecomment-1841642752
X-GitHub-Login: asmir-abdulahovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further investigation I think CubeMX is trying to execute binaries found in `~/.stm32cubemx/.jxbrowser-7.30.2/Chromium`, which were downloaded during the first startup.
I'm not sure if this is fixable without FHS env.

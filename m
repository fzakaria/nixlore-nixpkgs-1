From: "asmir-abdulahovic" <asmir-abdulahovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stm32cubemx: Can't initiate JxBrowser engine
Date: Tue, 09 Jan 2024 23:15:35 +0000
Message-ID: <272342.c1883945857@nixpkgs.nixlore.dev>
In-Reply-To: <272342@nixpkgs.nixlore.dev>
References: <272342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272342#issuecomment-1883945857
X-GitHub-Login: asmir-abdulahovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angaz
thanks, will make PR over the weekend most likely

@liarokapisv
I got simmilar error when I wanted to keep pached ~/.stm32cubemx/.../Chromium by setting chattr +i. 
So cube didn't get permissions to extract Chromium and failed.
Maybe try to remove/backup ~/.stm32cubemx and try again.

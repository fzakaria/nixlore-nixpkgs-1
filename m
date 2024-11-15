From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Fri, 15 Nov 2024 12:52:34 +0000
Message-ID: <314934.c2478747764@nixpkgs.nixlore.dev>
In-Reply-To: <314934@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#issuecomment-2478747764
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Builds fine, starts fine, but then crashes with the following error message after just a few seconds. Looks like a missing dependency at first glance.
> > `** (pyfa.py:37703): ERROR **: 15:02:36.485: Unable to spawn a new child process: Failed to spawn child process “/usr/lib/x86_64-linux-gnu/webkit2gtk-4.0/WebKitNetworkProcess” (No such file or directory)`
> 
> I just saw this and I'm still experiencing the same issue with both this version and the new automatically committed version. Is there a specific version of webkitgtk that makes it work for both of you?

Something is goes wrong when i try to update version aswell and try to build it that way, I started looking into using the source like the arch package does but i need help since I don't have a single clue how the `buildPythonApplication` outputs something I can run

#356168 help needed

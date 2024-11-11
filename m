From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Mon, 11 Nov 2024 18:22:09 +0000
Message-ID: <350966.c2468783104@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2468783104
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am a beta tester, and when I try to launch the client, I encounter the following error:
> 
> ```
> [11-11-2024 18:31:56] | DEBUG | lsb_release command failed with Os { code: 2, kind: NotFound, message: "No such file or directory" }
> ...
> [11-11-2024 18:31:56] | DEBUG | Process exited with code: 127
> [11-11-2024 18:31:56] | ERROR | Failed to launch client: Process exited with non-zero code: 127
> ```
> 
> Here is a link to the complete log: [Full Log](https://kappa.lol/WeDQE)

Seems like some assets aren't loading properly, from what I can see in the logs.

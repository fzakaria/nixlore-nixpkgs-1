From: "kranurag7" <kranurag7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: update version flag to match upstream
Date: Thu, 30 May 2024 17:08:37 +0000
Message-ID: <315725.c2140304500@nixpkgs.nixlore.dev>
In-Reply-To: <315725@nixpkgs.nixlore.dev>
References: <315725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315725#issuecomment-2140304500
X-GitHub-Login: kranurag7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @devusb 👋🏻, I think we can run version without having server installed. 

```bash
$ ./kubectl-gadget version
Client version: v0.28.1
Server version: not installed
$ echo $?
0
```
I think if you use `--version` flag then only servers are required. 
```bash
$ ./kubectl-gadget --version
FATA[0000] No running Inspektor Gadget instances found
```

Please let me know if I missed something here.

From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modrinth doesn't launch on unstable channel
Date: Wed, 11 Dec 2024 06:45:01 +0000
Message-ID: <359820.c2533767693@nixpkgs.nixlore.dev>
In-Reply-To: <359820@nixpkgs.nixlore.dev>
References: <359820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359820#issuecomment-2533767693
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ModrinthApp
fish: Job 1, 'ModrinthApp' terminated by signal SIGSEGV (Address boundary error)
```

I get the above whenever I try to launch Modrinth. None of the environment variables seem to do anything. Any idea if this could be nixpkgs related, or should I open an issue in Modrinth?

From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: 0.96a-RC10 -> 0.97a-RC7
Date: Mon, 05 Feb 2024 22:19:54 +0000
Message-ID: <286561.c1928245985@nixpkgs.nixlore.dev>
In-Reply-To: <286561@nixpkgs.nixlore.dev>
References: <286561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286561#issuecomment-1928245985
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to launch with
```
[nix-shell:~/.cache/nixpkgs-review/pr-286561]$ ./results/starsector/bin/starsector 
OpenJDK 64-Bit Server VM warning: ignoring option PermSize=192m; support was removed in 8.0
OpenJDK 64-Bit Server VM warning: ignoring option MaxPermSize=192m; support was removed in 8.0
Conflicting collector combinations in option list; please refer to the release notes for the combinations allowed
Error: Could not create the Java Virtual Machine.
Error: A fatal exception has occurred. Program will exit.
```

It seems that manual intervention will be required, fixing some of the JVM flags.

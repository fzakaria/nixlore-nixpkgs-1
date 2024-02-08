From: "head-gardener" <head-gardener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: 0.96a-RC10 -> 0.97a-RC8
Date: Thu, 08 Feb 2024 23:34:02 +0000
Message-ID: <287328.c1935096460@nixpkgs.nixlore.dev>
In-Reply-To: <287328@nixpkgs.nixlore.dev>
References: <287328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287328#issuecomment-1935096460
X-GitHub-Login: head-gardener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~ $ result/bin/starsector
OpenJDK 64-Bit Server VM warning: ignoring option PermSize=192m; support was removed in 8.0
OpenJDK 64-Bit Server VM warning: ignoring option MaxPermSize=192m; support was removed in 8.0
Conflicting collector combinations in option list; please refer to the release notes for the combinations allowed
Error: Could not create the Java Virtual Machine.
Error: A fatal exception has occurred. Program will exit.
~ [1]$
```
This release relies on jre7 and is incompatible with 8, at least in the startup script.

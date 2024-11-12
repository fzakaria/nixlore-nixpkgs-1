From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Tue, 12 Nov 2024 16:50:30 +0000
Message-ID: <350966.c2471057187@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2471057187
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Caused by: java.lang.UnsatisfiedLinkError: /home/joy/.local/share/noriskclient/runtimes/21/jdk-21.0.5+11-jre/lib/libawt_xawt.so: libXext.so.6: cannot open shared object file: No such file or directory
```

We most probably have to patch the launcher to use java from nixpkgs or wrap the package in an FHS env

we could also ask upstream to provide us with an option to set our own java that would also prevent launcher from downloading its own jvm, would be the best approach

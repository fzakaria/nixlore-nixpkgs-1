From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maltego not launching
Date: Mon, 29 Jul 2024 13:31:02 +0000
Message-ID: <330846.c2255959189@nixpkgs.nixlore.dev>
In-Reply-To: <330846@nixpkgs.nixlore.dev>
References: <330846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330846#issuecomment-2255959189
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get the issue. When I run it I get:
```
WARNING: package com.apple.eawt not in java.desktop
Config File path = /home/athena/.maltego/v4.7.0/etc/maltego.conf
canonical: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
javaHome: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
resource:com/paterva/maltego/java/config/jre/TestJDK.class -> /tmp/temp114566562479169726013191761812698/TestJDK.class
executing: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9/bin/java -classpath /tmp/temp114566562479169726013191761812698 TestJDK, in: .
 result: 0
 command execution finished
 out: 21.0.3, 21.0.3+9-nixos, N/A, Linux, amd64
jdkhome: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
canonical: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
javaHome: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
executing: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9/bin/java -classpath /tmp/temp114566562479169726013191761812698 TestJDK, in: .
 result: 0
 command execution finished
 out: 21.0.3, 21.0.3+9-nixos, N/A, Linux, amd64
jdkhome: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
canonical: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
javaHome: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
executing: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9/bin/java -classpath /tmp/temp114566562479169726013191761812698 TestJDK, in: .
 result: 0
 command execution finished
 out: 21.0.3, 21.0.3+9-nixos, N/A, Linux, amd64
jdkhome: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
canonical: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
javaHome: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
executing: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9/bin/java -classpath /tmp/temp114566562479169726013191761812698 TestJDK, in: .
 result: 0
 command execution finished
 out: 21.0.3, 21.0.3+9-nixos, N/A, Linux, amd64
jdkhome: /nix/store/k9snfnb9i9yc1ww9r0bb0vah9mgwjw7c-openjdk-21.0.3+9
WARNING: A terminally deprecated method in java.lang.System has been called
WARNING: System::setSecurityManager has been called by org.netbeans.TopSecurityManager (file:/nix/store/zhhb20183hm0vlwvlnqcdncxbipw3brc-maltego-4.7.0/share/maltego/platform/lib/boot.jar)
WARNING: Please consider reporting this to the maintainers of org.netbeans.TopSecurityManager
WARNING: System::setSecurityManager will be removed in a future release
```
My system:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, Athena OS, 24.11 (Vicuna), 24.11pre658304.b73c2221a46c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Try to run `sudo nix-channel --update` and retry.

From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: add gtk3 as a runtime dependency
Date: Sun, 11 Aug 2024 22:11:41 +0000
Message-ID: <333918.c2282905346@nixpkgs.nixlore.dev>
In-Reply-To: <333918@nixpkgs.nixlore.dev>
References: <333918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333918#issuecomment-2282905346
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it worked for me with
```
❯ nix run github:nixos/nixpkgs/nixos-24.05#dbeaver-bin
WARNING: Using incubator modules: jdk.incubator.vector, jdk.incubator.foreign
Warning: NLS unused message: Workbench_missingPropertyMessage in: org.eclipse.ui.internal.messages
> Start Eclipse Jobs Mechanism [org.eclipse.core.jobs 3.15.300.v20240418-0734]
> Start Equinox Java Authentication and Authorization Service (JAAS) [org.eclipse.equinox.security 1.4.300.v20240419-2334]
> Start DBeaver Application Standalone [org.jkiss.dbeaver.ui.app.standalone 24.0.5.202405191503]
> Start Интерфейс приложения IDE Eclipse [org.eclipse.ui.ide.application 1.5.400.v20240416-0658]
> Start Eclipse IDE UI [org.eclipse.ui.ide 3.22.200.v20240424-0956]
> Start jna [com.sun.jna 5.14.0.v20231211-1200]
> Start DBeaver UI [org.jkiss.dbeaver.ui 5.1.146.202405191503]
> Start Expression Language [org.eclipse.core.expressions 3.9.400.v20240413-1529]
> Start DBeaver Usage Statistics [org.jkiss.dbeaver.ui.statistics 1.0.27.202405191503]
2024-08-12 01:08:27.329 - send collected statistics
> Start DBeaver Desktop Application Core [org.jkiss.dbeaver.core 24.0.5.202405191503]
2024-08-12 01:08:27.341 - DBeaver 24.0.5.202405191503 is starting
2024-08-12 01:08:27.342 - OS: Linux 6.10.3 (amd64)
2024-08-12 01:08:27.342 - Java version: 17.0.7 by N/A (64bit)
2024-08-12 01:08:27.342 - Install path: '/nix/store/qi3vvlia54sc762mqw06y22c1agkjxpj-dbeaver-bin-24.0.5/opt/dbeaver'
2024-08-12 01:08:27.342 - Instance path: 'file:/home/spiage/.local/share/DBeaverData/workspace6/'
2024-08-12 01:08:27.342 - Memory available 132Mb/1024Mb
2024-08-12 01:08:27.343 - Create display
2024-08-12 01:08:27.395 - Initialize desktop platform...
2024-08-12 01:08:27.439 - BounceCastle bundle found. Use JCE provider BC
> Start Core File Systems [org.eclipse.core.filesystem 1.10.400.v20240426-1040]

```

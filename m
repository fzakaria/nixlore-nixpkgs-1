From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: add gtk3 as a runtime dependency
Date: Sun, 11 Aug 2024 22:30:57 +0000
Message-ID: <333918.c2282909799@nixpkgs.nixlore.dev>
In-Reply-To: <333918@nixpkgs.nixlore.dev>
References: <333918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333918#issuecomment-2282909799
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but it's still work with:
```
❯ nix run github:nixos/nixpkgs/4d10225ee46c0ab16332a2450b493e0277d1741a#dbeaver-bin
WARNING: Using incubator modules: jdk.incubator.foreign, jdk.incubator.vector
Warning: NLS unused message: Workbench_missingPropertyMessage in: org.eclipse.ui.internal.messages
> Start Eclipse Jobs Mechanism [org.eclipse.core.jobs 3.15.300.v20240418-0734]
> Start Equinox Java Authentication and Authorization Service (JAAS) [org.eclipse.equinox.security 1.4.300.v20240419-2334]
> Start DBeaver Application Standalone [org.jkiss.dbeaver.ui.app.standalone 24.1.3.202407211303]
> Start Интерфейс приложения IDE Eclipse [org.eclipse.ui.ide.application 1.5.400.v20240416-0658]
> Start Eclipse IDE UI [org.eclipse.ui.ide 3.22.200.v20240524-2010]
> Start jna [com.sun.jna 5.14.0.v20231211-1200]
> Start DBeaver UI [org.jkiss.dbeaver.ui 5.1.150.202407211303]
> Start Expression Language [org.eclipse.core.expressions 3.9.400.v20240413-1529]
> Start DBeaver Usage Statistics [org.jkiss.dbeaver.ui.statistics 1.0.31.202407211303]
> Start DBeaver Desktop Application Core [org.jkiss.dbeaver.core 24.1.3.202407211303]
2024-08-12 01:28:59.777 - DBeaver 24.1.3.202407211303 is starting
2024-08-12 01:28:59.777 - OS: Linux 6.10.4 (amd64)
2024-08-12 01:28:59.777 - Java version: 17.0.11 by N/A (64bit)
2024-08-12 01:28:59.777 - Install path: '/nix/store/pdbkjph8xsv3iq2rr1p6ww7vl1g1ajlk-dbeaver-bin-24.1.3/opt/dbeaver'
2024-08-12 01:28:59.777 - Instance path: 'file:/home/spiage/.local/share/DBeaverData/workspace6/'

```

From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: change JDK version to 21
Date: Mon, 30 Jun 2025 12:22:06 +0000
Message-ID: <421209.r2971024293@nixpkgs.nixlore.dev>
In-Reply-To: <421209@nixpkgs.nixlore.dev>
References: <421209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421209#pullrequestreview-2971024293
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM on darwin

https://github.com/user-attachments/assets/978483a3-07f3-4349-8b55-a3236da7a804

log
```console
› dbeaver
> Start DBeaver Application Standalone [org.jkiss.dbeaver.ui.app.standalone 25.1.1.202506221557]
> Start Eclipse IDE UI Application [org.eclipse.ui.ide.application 1.5.700.v20250514-1719]
> Start Eclipse Jobs Mechanism [org.eclipse.core.jobs 3.15.600.v20250513-1234]
> Start DBeaver Command Line Model [org.jkiss.dbeaver.model.cli 1.0.2.202506221557]
> Start Eclipse IDE UI [org.eclipse.ui.ide 3.22.600.v20250523-1502]
> Start DBeaver Model Registry [org.jkiss.dbeaver.registry 1.0.151.202506221557]
> Start jna [com.sun.jna 5.17.0.v20250316-1700]
> Start DBeaver UI Editors - Base [org.jkiss.dbeaver.ui.editors.base 1.0.157.202506221557]
> Start DBeaver UI [org.jkiss.dbeaver.ui 5.1.172.202506221557]
> Start Expression Language [org.eclipse.core.expressions 3.9.400.v20240413-1529]
> Start DBeaver Usage Statistics [org.jkiss.dbeaver.ui.statistics 1.0.53.202506221557]
> Start DBeaver UI Editors - Connections [org.jkiss.dbeaver.ui.editors.connection 1.0.148.202506221557]
> Start DBeaver Desktop Application Core [org.jkiss.dbeaver.core 25.1.1.202506221557]
2025-06-30 20:18:54.422 - DBeaver 25.1.1.202506221557 is starting
2025-06-30 20:18:54.422 - OS: Mac OS X 15.4.1 (aarch64)
2025-06-30 20:18:54.422 - Java version: 21.0.5 by Eclipse Adoptium (64bit)
2025-06-30 20:18:54.422 - Install path: '/nix/store/6vifqfwp64782kqbff9bgsd72fmbcii6-dbeaver-bin-25.1.1/Applications/dbeaver.app/Contents/Eclipse'
2025-06-30 20:18:54.422 - Instance path: 'file:/Users/yzx9/Library/DBeaverData/workspace6/'
2025-06-30 20:18:54.423 - Memory available 108Mb/1024Mb
2025-06-30 20:18:54.425 - Create display
2025-06-30 20:18:54.608 - Initialize desktop platform...
2025-06-30 20:18:54.662 - BounceCastle bundle found. Use JCE provider BC
> Start Core File Systems [org.eclipse.core.filesystem 1.11.200.v20250513-1234]
> Start Core Resource Management [org.eclipse.core.resources 3.22.200.v20250513-1234]
> Start Team Support Core [org.eclipse.team.core 3.10.700.v20250313-0656]
> Start DBeaver UI Navigator [org.jkiss.dbeaver.ui.navigator 1.0.157.202506221557]
```

Reviewed-by: yzx9 <yzx9@users.noreply.github.com>

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-usbloader: 7.1 -> 7.2
Date: Sun, 08 Dec 2024 12:49:23 +0000
Message-ID: <352527.c2525785500@nixpkgs.nixlore.dev>
In-Reply-To: <352527@nixpkgs.nixlore.dev>
References: <352527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352527#issuecomment-2525785500
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352527`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ns-usbloader

---
```
       > [INFO] ------------------------------------------------------------------------
       > [INFO] BUILD FAILURE
       > [INFO] ------------------------------------------------------------------------
       > [INFO] Total time:  01:08 min
       > [INFO] Finished at: 2024-12-08T12:48:21Z
       > [INFO] ------------------------------------------------------------------------
       > [ERROR] Failed to execute goal on project ns-usbloader: Could not collect dependencies for project loper:ns-usbloader:jar:7.2
       > [ERROR] Failed to read artifact descriptor for ru.redrise:libKonogonka:jar:0.1
       > [ERROR]   Caused by: The following artifacts could not be resolved: ru.redrise:libKonogonka:pom:0.1 (absent): Could not transfer artifact ru.redrise:libKonogonka:pom:0.1 from/to redrise (https://repo.redrise.ru/releases): No route to host
       > [ERROR]
       > [ERROR] -> [Help 1]
       > [ERROR]
       > [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
       > [ERROR] Re-run Maven using the -X switch to enable full debug logging.
       > [ERROR]
       > [ERROR] For more information about the errors and possible solutions, please read the following articles:
       > [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/DependencyResolutionException
```

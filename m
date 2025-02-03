From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: 21.0.5+11 -> 21.0.6-ga
Date: Mon, 03 Feb 2025 10:49:50 +0000
Message-ID: <379060.c2630595433@nixpkgs.nixlore.dev>
In-Reply-To: <379060@nixpkgs.nixlore.dev>
References: <379060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379060#issuecomment-2630595433
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building locally cause this issue, seems that GA is not a valid version build, so that explains why nixpkgs-update used the 21.0.6+7
```
builder for '/nix/store/9y41nd6n0q51hjfgn5mn76agym9gw5jz-openjdk-21.0.6-ga.drv' failed with exit code 1;
       last 25 log lines:
       > checking for stat... /nix/store/j78cpriz6wkn9p2mkw742iix9hbkpbv2-coreutils-9.5/bin/stat
       > checking for time... time [builtin]
       > checking for flock... [not found]
       > checking for dtrace... [not found]
       > checking for gpatch... [not found]
       > checking for patch... /nix/store/wmpdxl43zpadcfb6wdsrp2b20jch3rkz-patch-2.7.6/bin/patch
       > checking if date is a GNU compatible version... yes
       > checking for ulimit... ulimit [builtin]
       > checking bash version... 5.2.37
       > checking if bash supports pipefail... yes
       > checking if bash supports errexit (-e)... yes
       > checking pkg-config is at least version 0.9.0... yes
       > checking for default LOG value...
       > checking for JMOD compression type... zip-6, default
       > checking if packaged modules are kept... enabled, default
       > checking for --with-build-user... nixbld, default
       > checking for --with-jdk-rc-name... OpenJDK Platform, default
       > checking for --with-vendor-name... N/A, default
       > checking for --with-jdk-rc-company-name... N/A, default
       > checking for --with-vendor-url... https://openjdk.org/, default
       > checking for --with-vendor-bug-url... https://bugreport.java.com/bugreport/, default
       > checking for --with-vendor-vm-bug-url... https://bugreport.java.com/bugreport/crash.jsp, default
       > checking for --with-version-string... <none>, default
       > configure: error: "a" is not a valid numerical value for VERSION_BUILD
       > configure exiting with result code 1
       For full logs, run 'nix log /nix/store/9y41nd6n0q51hjfgn5mn76agym9gw5jz-openjdk-21.0.6-ga.drv'
```

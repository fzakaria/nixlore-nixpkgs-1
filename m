From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Sat, 03 May 2025 17:03:49 +0000
Message-ID: <397129.c2848714284@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#issuecomment-2848714284
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenJFX seems to fetch platform-specific gradle dependencies (here: ofborg an aarch64-linux)

```
* What went wrong:
Execution failed for task ':swt:compileJava'.
> Could not resolve all files for configuration ':swt:compileClasspath'.
   > Could not find :org.eclipse.swt.gtk.linux.aarch64_3.124.200.v20231113-1355:.
     Searched in the following locations:
       - https://download.eclipse.org/eclipse/updates/4.30/R-4.30-202312010110/plugins/org.eclipse.swt.gtk.linux.aarch64_3.124.200.v20231113-1355.jar
     Required by:
         project :swt
```
OpenJFX 23 and older build successfully.

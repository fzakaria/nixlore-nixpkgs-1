From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.5.3
Date: Sat, 01 Mar 2025 21:17:00 +0000
Message-ID: <361701.c2692424010@nixpkgs.nixlore.dev>
In-Reply-To: <361701@nixpkgs.nixlore.dev>
References: <361701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361701#issuecomment-2692424010
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with download error. Similar issue when trying to update the cache:
```
Execution failed for task ':nixDownloadDeps'.
> Could not resolve all files for configuration ':compileClasspath'.
   > Could not find javax.media.jai:com.springsource.javax.media.jai.core:1.1.3.
     Searched in the following locations:
       - https://repository.jboss.org/nexus/content/repositories/thirdparty-releases/javax/media/jai/com.springsource.javax.media.jai.core/1.1.3/com.springsource.javax.media.jai.core-1.1.3.pom
       - https://repository.springsource.com/maven/bundles/external/javax/media/jai/com.springsource.javax.media.jai.core/1.1.3/com.springsource.javax.media.jai.core-1.1.3.pom
       - file:/homeless-shelter/.m2/repository/javax/media/jai/com.springsource.javax.media.jai.core/1.1.3/com.springsource.javax.media.jai.core-1.1.3.pom
       - https://repo.maven.apache.org/maven2/javax/media/jai/com.springsource.javax.media.jai.core/1.1.3/com.springsource.javax.media.jai.core-1.1.3.pom
     Required by:
         root project : > de.intarsys.opensource:jPodRenderer:5.6
```

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.26.2
Date: Fri, 18 Oct 2024 10:23:27 +0000
Message-ID: <286658.r2377689323@nixpkgs.nixlore.dev>
In-Reply-To: <286658@nixpkgs.nixlore.dev>
References: <286658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286658#pullrequestreview-2377689323
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does not build

```
FAILURE: Build failed with an exception.

* Where:
Build file '/build/source/buildSrc/build.gradle.kts' line: 3

* What went wrong:
Plugin [id: 'org.gradle.kotlin.kotlin-dsl', version: '4.5.0'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:4.5.0')
  Searched in the following repositories:
    MavenRepo
    Gradle Central Plugin Repository
```

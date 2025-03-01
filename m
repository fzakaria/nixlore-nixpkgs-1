From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.5.3
Date: Sat, 01 Mar 2025 21:22:07 +0000
Message-ID: <361701.c2692426179@nixpkgs.nixlore.dev>
In-Reply-To: <361701@nixpkgs.nixlore.dev>
References: <361701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361701#issuecomment-2692426179
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download issues are fixed with version 5.4, now it fails with:
```
A problem occurred configuring root project 'Audiveris'.
> Could not create task ':writeClasspathFile'.
   > Could not get unknown property 'runtimeClasspath' for configuration container for root project 'Audiveris' of type org.gradle.api.internal.artifacts.configurations.DefaultConfigurationContainer.
```

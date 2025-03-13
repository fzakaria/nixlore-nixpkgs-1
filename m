From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Thu, 13 Mar 2025 11:59:37 +0000
Message-ID: <389363.c2721013472@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2721013472
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whoops, that's not very helpful. Maven deps seem to be broken:
> 
> ```
> Error building classpath. Failed to read artifact descriptor for org.clojure:clojure:jar:1.11.1
> org.eclipse.aether.resolution.ArtifactDescriptorException: Failed to read artifact descriptor for org.clojure:clojure:jar:1.11.1
>         at org.apache.maven.repository.internal.DefaultArtifactDescriptorReader.loadPom(DefaultArtifactDescriptorReader.java:255)
>         at org.apache.maven.repository.internal.DefaultArtifactDescriptorReader.readArtifactDescriptor(DefaultArtifactDescriptorReader.java:171)
>         at org.eclipse.aether.internal.impl.DefaultRepositorySystem.readArtifactDescriptor(DefaultRepositorySystem.java:263)
>         at clojure.tools.deps.extensions.maven$read_descriptor.invokeStatic(maven.clj:115)
>         at clojure.tools.deps.extensions.maven$fn__1322.invokeStatic(maven.clj:143)
>         at clojure.tools.deps.extensions.maven$fn__1322.invoke(maven.clj:143)
>         at clojure.lang.MultiFn.invoke(MultiFn.java:244)
>         at clojure.tools.deps$expand_deps$children_task__929$fn__931$fn__932.invoke(deps.clj:416)
> ```
> 
> But you might've already figured that out 😆 ...

Which derivation failed? The main one or the `maven-deps` one?

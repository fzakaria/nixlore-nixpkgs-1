From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Tue, 01 Oct 2024 07:32:23 +0000
Message-ID: <339197.c2385008044@nixpkgs.nixlore.dev>
In-Reply-To: <339197@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#issuecomment-2385008044
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar error:

```
> Task :plugins:nf-console:compileGroovy
> Task :plugins:nf-console:classes
> Task :plugins:nf-codecommit:compileGroovy
> Task :plugins:nf-codecommit:classes
> Task :plugins:nf-amazon:classes
> Task :plugins:nf-tower:compileGroovy
> Task :plugins:nf-tower:classes
> Task :plugins:nf-wave:compileGroovy
> Task :plugins:nf-wave:classes
> Task :plugins:nf-google:compileGroovy
> Task :plugins:nf-google:classes

> Task :plugins:nf-azure:compileGroovy
07:28:45.138 [/127.0.0.1:53237 to /127.0.0.1:53235 workers] DEBUG com.azure.core.implementation.ReflectionUtils -- Attempting to use java.lang.invoke package to handle reflection.
07:28:45.146 [/127.0.0.1:53237 to /127.0.0.1:53235 workers] DEBUG com.azure.core.implementation.ReflectionUtils -- Successfully used java.lang.invoke package to handle reflection.

> Task :plugins:nf-azure:classes
> Task :compile
> Task :nextflow:shadowJar

> Task :packDist
+ Nextflow package `ALL` copied to: /private/tmp/nix-build-nextflow-24.08.0-edge.drv-0/source/build/releases/nextflow-24.08.0-edge-dist


> Task :packOne FAILED
Attempt to copy /private/tmp/nix-build-nextflow-24.08.0-edge.drv-0/source/modules/nextflow/build/libs/nextflow-24.08.0-edge-one.jar to /var/empty/.nextflow/framework/24.08.0-edge/nextflow-24.08.0-edge-one.jar usi>

FAILURE: Build failed with an exception.

* Where:
Script '/private/tmp/nix-build-nextflow-24.08.0-edge.drv-0/source/packing.gradle' line: 97

* What went wrong:
Execution failed for task ':packOne'.
> Failed to copy /private/tmp/nix-build-nextflow-24.08.0-edge.drv-0/source/modules/nextflow/build/libs/nextflow-24.08.0-edge-one.jar to /var/empty/.nextflow/framework/24.08.0-edge/nextflow-24.08.0-edge-one.jar du>

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.
```

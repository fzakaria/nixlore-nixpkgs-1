From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Tue, 09 Jan 2024 01:17:55 +0000
Message-ID: <278498.rc1445530065@nixpkgs.nixlore.dev>
In-Reply-To: <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1445530065
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytecode-viewer/make-deterministic.patch b/pkgs/by-name/by/bytecode-viewer/make-deterministic.patch
> @@ -0,0 +1,73 @@
> [...]
> ++            </plugin>
> ++            <plugin>
> ++                <groupId>org.apache.maven.plugins</groupId>
> ++                <artifactId>maven-surefire-plugin</artifactId>
> ++                <version>3.1.2</version>
> ++            </plugin>
> +         </plugins>
> +     </build>

```suggestion
     </build>

```

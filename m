From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: Improve toolchains test
Date: Fri, 25 Apr 2025 19:03:45 +0000
Message-ID: <395965.rc2060754573@nixpkgs.nixlore.dev>
In-Reply-To: <395965.patch.6901ff202614@nixpkgs.nixlore.dev>
References: <395965@nixpkgs.nixlore.dev> <395965.patch.6901ff202614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395965#discussion_r2060754573
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchains/src/main/java/Main.java b/pkgs/development/tools/build-managers/gradle/tests/toolchains/src/main/java/Main.java
> @@ -0,0 +1,5 @@
> +public class Main {
> +    public static void main(String[] args) {
> +        System.out.println("JAVA_VERSION: " + System.getProperty("java.version"));

```suggestion
        System.out.println(System.getProperty("java.version"));
```

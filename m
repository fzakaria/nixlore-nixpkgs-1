From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Wed, 17 Sep 2025 15:31:49 +0000
Message-ID: <357162.rc2355929683@nixpkgs.nixlore.dev>
In-Reply-To: <357162.rc2354068099@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev> <357162.rc2354068099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#discussion_r2355929683
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
> @@ -1,6 +1,6 @@
>  # Java {#sec-language-java}
>  
> -Ant-based Java packages are typically built from source as follows:
> +Java packages are typically built from source as follows:

I've replaced the Ant parts of the example with a custom `buildPhase` that invokes `javac` and `jar`, and added a comment above that `buildPhase` to make sure people see the tip about the builders and hooks.

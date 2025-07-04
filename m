From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: add {jre21, jre17, jre11}
Date: Fri, 04 Jul 2025 07:46:15 +0000
Message-ID: <422184.rc2184651869@nixpkgs.nixlore.dev>
In-Reply-To: <422184.rc2184643204@nixpkgs.nixlore.dev>
References: <422184@nixpkgs.nixlore.dev> <422184.rc2184643204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422184#discussion_r2184651869
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5632,17 +5632,59 @@ with pkgs;
> [...]
> +      "jdk.charsets"
> +      "jdk.localedata"
> +      "jdk.crypto.ec"
> +      "jdk.crypto.cryptoki"
> +      "jdk.security.auth"
> +      "jdk.unsupported"
> +      "jdk.zipfs"
> +    ];

Hi,

Is common list from my old work on java.
"java.se" is call module automatically.
Other is for correct support of apps use jre.

That the result : 

```
java.base@21.0.7
java.compiler@21.0.7
java.datatransfer@21.0.7
java.desktop@21.0.7
java.instrument@21.0.7
java.logging@21.0.7
java.management@21.0.7
java.management.rmi@21.0.7
java.naming@21.0.7
java.net.http@21.0.7
java.prefs@21.0.7
java.rmi@21.0.7
java.scripting@21.0.7
java.se@21.0.7
java.security.jgss@21.0.7
java.security.sasl@21.0.7
java.sql@21.0.7
java.sql.rowset@21.0.7
java.transaction.xa@21.0.7
java.xml@21.0.7
java.xml.crypto@21.0.7
jdk.charsets@21.0.7
jdk.crypto.cryptoki@21.0.7
jdk.crypto.ec@21.0.7
jdk.localedata@21.0.7
jdk.security.auth@21.0.7
jdk.unsupported@21.0.7
jdk.zipfs@21.0.7
```

Best Regards

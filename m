From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2024.5 -> 1.2024.6
Date: Sun, 18 Aug 2024 02:44:20 +0000
Message-ID: <325031.c2295078351@nixpkgs.nixlore.dev>
In-Reply-To: <325031@nixpkgs.nixlore.dev>
References: <325031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325031#issuecomment-2295078351
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `plantuml-c4` error is:

```
plantuml-c4> Error: A JNI error has occurred, please check your installation and try again
plantuml-c4> Exception in thread "main" java.lang.SecurityException: Invalid signature file digest for Manifest main attributes
```

So it looks like https://github.com/plantuml/plantuml/issues/1850

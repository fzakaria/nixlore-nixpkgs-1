From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alda: build from source
Date: Sun, 30 Mar 2025 12:50:55 +0000
Message-ID: <393878.c2764549701@nixpkgs.nixlore.dev>
In-Reply-To: <393878@nixpkgs.nixlore.dev>
References: <393878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393878#issuecomment-2764549701
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added Java team in case someone knows how to fix this error on Darwin: (`__darwinAllowLocalNetworking = true;` is set)

```
FAILURE: Build failed with an exception.

* What went wrong:
Could not connect to the Gradle daemon.
```

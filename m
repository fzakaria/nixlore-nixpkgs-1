From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] endless-sky: 0.10.10 -> 0.10.12
Date: Sun, 23 Mar 2025 10:48:28 +0000
Message-ID: <388189.c2746142122@nixpkgs.nixlore.dev>
In-Reply-To: <388189@nixpkgs.nixlore.dev>
References: <388189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388189#issuecomment-2746142122
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the patch needs updating.

Would it be possible to override these entries in `Files.cpp` at build time?

```
static const string LOCAL_PATH = "/usr/local/";
static const string STANDARD_PATH = "/usr/";
```

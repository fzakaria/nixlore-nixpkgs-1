From: "Oops418" <Oops418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 1.2.0 -> 1.2.1
Date: Tue, 01 Apr 2025 09:39:42 +0000
Message-ID: <387617.c2768780586@nixpkgs.nixlore.dev>
In-Reply-To: <387617@nixpkgs.nixlore.dev>
References: <387617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387617#issuecomment-2768780586
X-GitHub-Login: Oops418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, @cpcloud 
I'm encountering an issue with launching the DuckDB UI. According to the [official documentation](https://duckdb.org/docs/stable/extensions/ui.html), the UI should be accessible using the `-ui` parameter.

However, when I run the command `duckdb -ui`, I receive the following error:

```shell
duckdb -ui
Catalog Error:
Table Function with name "start_ui" is not in the catalog, but it exists in the ui extension.

Please try installing and loading the ui extension by running:
INSTALL ui;
LOAD ui;

Alternatively, consider enabling auto-install and auto-load by running:
SET autoinstall_known_extensions=1;
SET autoload_known_extensions=1;
v1.2.1 8e52ec4395
Enter ".help" for usage hints.
D 
```

This behavior differs from what I observe on macOS, where the -ui parameter launches the UI as expected.

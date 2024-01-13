From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snakemake: 8.0.1 -> 8.2.1
Date: Sat, 13 Jan 2024 00:14:40 +0000
Message-ID: <280332.c1890169441@nixpkgs.nixlore.dev>
In-Reply-To: <280332@nixpkgs.nixlore.dev>
References: <280332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280332#issuecomment-1890169441
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff -aru /nix/store/5n652pdgnymxd4rpkm4ajmxkbl3bb6ja-source/snakemake/_version.py /nix/store/m2iwb0cwy472bgzksrwjr9axghxmbhyv-source/snakemake/_version.py
--- /nix/store/5n652pdgnymxd4rpkm4ajmxkbl3bb6ja-source/snakemake/_version.py	1969-12-31 19:00:01.000000000 -0500
+++ /nix/store/m2iwb0cwy472bgzksrwjr9axghxmbhyv-source/snakemake/_version.py	1969-12-31 19:00:01.000000000 -0500
@@ -25,7 +25,7 @@
     # setup.py/versioneer.py will grep for the variable names, so they must
     # each be defined on a line of their own. _version.py will just call
     # get_keywords().
-    git_refnames = " (HEAD -> main, tag: v8.1.1)"
+    git_refnames = " (tag: v8.1.1)"
     git_full = "551cba1eb121bbafaf04c296e7c6863bb354bd89"
     git_date = "2024-01-11 12:23:59 +0100"
     keywords = {"refnames": git_refnames, "full": git_full, "date": git_date}
```

https://github.com/snakemake/snakemake/blob/main/snakemake/_version.py
https://github.com/python-versioneer/python-versioneer/blob/master/_version.py
https://github.com/python-versioneer/python-versioneer/issues/217

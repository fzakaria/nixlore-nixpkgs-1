From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lingua: enable tests and Python 3.12 support
Date: Fri, 08 Mar 2024 01:07:29 +0000
Message-ID: <282877.c1984869674@nixpkgs.nixlore.dev>
In-Reply-To: <282877@nixpkgs.nixlore.dev>
References: <282877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282877#issuecomment-1984869674
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
holidays> Traceback (most recent call last):
holidays>   File "/build/source/./scripts/l10n/generate_po_files.py", line 125, in <module>
holidays>     POGenerator.run()
holidays>   File "/build/source/./scripts/l10n/generate_po_files.py", line 121, in run
holidays>     POGenerator().process_countries()
holidays>   File "/build/source/./scripts/l10n/generate_po_files.py", line 77, in process_countries
holidays>     create_pot_file(
holidays>   File "/nix/store/b64rfm70j5s8mqbqr8rkwk87rfvyvnc0-python3.11-click-8.1.7/lib/python3.11/site-packages/click/core.py", line 1157, in __call__
holidays>     return self.main(*args, **kwargs)
holidays>            ^^^^^^^^^^^^^^^^^^^^^^^^^^
holidays>   File "/nix/store/b64rfm70j5s8mqbqr8rkwk87rfvyvnc0-python3.11-click-8.1.7/lib/python3.11/site-packages/click/core.py", line 1078, in main
holidays>     rv = self.invoke(ctx)
holidays>          ^^^^^^^^^^^^^^^^
holidays>   File "/nix/store/b64rfm70j5s8mqbqr8rkwk87rfvyvnc0-python3.11-click-8.1.7/lib/python3.11/site-packages/click/core.py", line 1434, in invoke
holidays>     return ctx.invoke(self.callback, **ctx.params)
holidays>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
holidays>   File "/nix/store/b64rfm70j5s8mqbqr8rkwk87rfvyvnc0-python3.11-click-8.1.7/lib/python3.11/site-packages/click/core.py", line 783, in invoke
holidays>     return __callback(*args, **kwargs)
holidays>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
holidays>   File "/nix/store/5ndchzq44rr2mb0p6a4mgik1vchcvqvs-python3.11-lingua-4.15.0/lib/python3.11/site-packages/lingua/extract.py", line 388, in main
holidays>     register_extractors()
holidays>   File "/nix/store/5ndchzq44rr2mb0p6a4mgik1vchcvqvs-python3.11-lingua-4.15.0/lib/python3.11/site-packages/lingua/extractors/__init__.py", line 169, in register_extractors
holidays>     for entry_point in entry_points("lingua.extractors"):
holidays>                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
holidays> TypeError: entry_points() takes 0 positional arguments but 1 was given
```

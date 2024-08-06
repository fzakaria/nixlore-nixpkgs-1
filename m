From: "JeremiahSecrist" <JeremiahSecrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] live555: 2024.05.30 -> 2024.06.26
Date: Tue, 06 Aug 2024 03:47:12 +0000
Message-ID: <332628.c2270326421@nixpkgs.nixlore.dev>
In-Reply-To: <332628@nixpkgs.nixlore.dev>
References: <332628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332628#issuecomment-2270326421
X-GitHub-Login: JeremiahSecrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/hcnjzb575xkg3bb5981yidf0sdddshzc-castero-0.9.5.drv' failed with exit code 139;
       last 10 log lines:
       >   File "/nix/store/hmx1fgrr96wkr5sjdjcx9sr4nary39f0-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
       >   File "/nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/config/__init__.py", line 178 in main
       >   File "/nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/config/__init__.py", line 206 in console_main
       >   File "/nix/store/fpyc2jjhp59fjd2vmks7kih8421zsmqc-python3.12-pytest-8.2.2/lib/python3.12/site-packages/pytest/__main__.py", line 7 in <module>
       >   File "<frozen runpy>", line 88 in _run_code
       >   File "<frozen runpy>", line 198 in _run_module_as_main
       >
       > Extension modules: greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_cqueue, _cffi_backend, gevent._gevent_c_semaphore, gevent._gevent_c_imap, lxml._elementpath, lxml.etree (total: 17)
       > /nix/store/0mbl9d00sgnqcw6cli8lbn53nw4hlb0s-pytest-check-hook/nix-support/setup-hook: line 53:   281 Segmentation fault      (core dumped) /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/bin/python3.12 -m pytest -k "not test_datafile_download" tests
       > /nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux/setup: line 1655: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/hcnjzb575xkg3bb5981yidf0sdddshzc-castero-0.9.5.drv'.

```

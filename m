From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot-plugins.gitea: init at 1.7.2
Date: Mon, 06 Nov 2023 09:25:17 +0000
Message-ID: <261453.c1794396924@nixpkgs.nixlore.dev>
In-Reply-To: <261453@nixpkgs.nixlore.dev>
References: <261453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261453#issuecomment-1794396924
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still seems to fail to build here:
```
> ======================================================================
> ERROR: auth (unittest.loader._FailedTest.auth)
> ----------------------------------------------------------------------
> ImportError: Failed to import test module: auth
> Traceback (most recent call last):
>   File "/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/unittest/loader.py", line 154, in loadTestsFromName
>     module = __import__(module_name)
>              ^^^^^^^^^^^^^^^^^^^^^^^
>   File "/build/buildbot-gitea-1.7.2/buildbot_gitea/auth.py", line 1, in <module>
>     from buildbot.www.oauth2 import OAuth2Auth
>   File "/nix/store/brma6fpw5nprayfmn4b9kvrx8pq7b7nd-buildbot-3.9.2/lib/python3.11/site-packages/buildbot/www/oauth2.py", line 24, in <module>
>     import requests
> ModuleNotFoundError: No module named 'requests'
>
>
> ----------------------------------------------------------------------
> Ran 1 test in 0.000s
>
> FAILED (errors=1)
> Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
> error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.python.pkgs.pytest-homeassistant-custom-component: init at 0.13.147
Date: Mon, 22 Jul 2024 14:54:00 +0000
Message-ID: <329121.c2243162364@nixpkgs.nixlore.dev>
In-Reply-To: <329121@nixpkgs.nixlore.dev>
References: <329121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329121#issuecomment-2243162364
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fail to understand why govee-lan's tests don't work:
```
============================= test session starts ==============================
platform linux -- Python 3.12.4, pytest-8.2.2, pluggy-1.5.0
rootdir: /build/source
configfile: setup.cfg
testpaths: tests
plugins: homeassistant-custom-component-0.13.147, anyio-4.3.0, asyncio-0.23.6, socket-0.7.0, requests-mock-1.12.1, syrupy-4.6.1
asyncio: mode=Mode.STRICT
collected 1 item                                                               

tests/test_init.py s                                                     [100%]

=============================== warnings summary ===============================
tests/test_init.py::test_async_setup
  /nix/store/6m4rxk7rn1ncads8mfjp55hxphzyfr2j-python3.12-pytest-8.2.2/lib/python3.12/site-packages/_pytest/python.py:151: PytestUnhandledCoroutineWarning: async def functions are not natively supported and have been skipped.
  You need to install a suitable plugin for your async framework, for example:
    - anyio
    - pytest-asyncio
    - pytest-tornasync
    - pytest-trio
    - pytest-twisted
    warnings.warn(PytestUnhandledCoroutineWarning(msg.format(nodeid)))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
======================== 1 skipped, 1 warning in 0.19s =========================
```

From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_python3Packages.kornia-rs_0.1.2_=E2=86=92_0?= =?utf-8?q?.1.8?=
Date: Thu, 28 Aug 2025 03:20:44 +0000
Message-ID: <395057.c3231665518@nixpkgs.nixlore.dev>
In-Reply-To: <395057@nixpkgs.nixlore.dev>
References: <395057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395057#issuecomment-3231665518
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is breaking python-kornia:

```
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for kornia-0.8.1-py2.py3-none-any.whl
       >   - kornia-rs>=0.1.9 not satisfied by version 0.1.2
```

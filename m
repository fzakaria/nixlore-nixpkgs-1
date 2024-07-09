From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.django_4: 4.2.12 -> 4.2.14
Date: Tue, 09 Jul 2024 22:16:53 +0000
Message-ID: <325899.c2218824999@nixpkgs.nixlore.dev>
In-Reply-To: <325899@nixpkgs.nixlore.dev>
References: <325899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325899#issuecomment-2218824999
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to `staging-next` for testing, this appears to break `django-storages`' tests

```
FAILED tests/test_dropbox.py::DropboxTest::test_save - django.core.exceptions.SuspiciousFileOperation: Detected path traversal att...
FAILED tests/test_dropbox.py::DropboxRootPathTest::test_saves - django.core.exceptions.SuspiciousFileOperation: Detected path traversal att...
```

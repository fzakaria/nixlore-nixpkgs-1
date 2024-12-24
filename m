From: "dustyhorizon" <dustyhorizon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.opentelemetry-instrumentation
Date: Tue, 24 Dec 2024 15:26:31 +0000
Message-ID: <366851.c2561231533@nixpkgs.nixlore.dev>
In-Reply-To: <366851@nixpkgs.nixlore.dev>
References: <366851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366851#issuecomment-2561231533
X-GitHub-Login: dustyhorizon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is caused by python 3.12.8, specifically as part of this change

> [gh-104745](https://github.com/python/cpython/issues/104745): Limit starting a patcher (from [unittest.mock.patch()](https://docs.python.org/release/3.12.8/library/unittest.mock.html#unittest.mock.patch) or [unittest.mock.patch.object()](https://docs.python.org/release/3.12.8/library/unittest.mock.html#unittest.mock.patch.object)) more than once without stopping it

Closing this as it is unrelated to `opentelemetry-instrumentation` specifically.

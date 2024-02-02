From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lttng: init at 2.13.11
Date: Fri, 02 Feb 2024 08:04:49 +0000
Message-ID: <285390.c1923282212@nixpkgs.nixlore.dev>
In-Reply-To: <285390@nixpkgs.nixlore.dev>
References: <285390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285390#issuecomment-1923282212
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done and done.

Thanks.

> I have switched to using the `PYTHON` and `PYTHON_CONFIG` environment variables to avoid polluting the `nativeBuildInputs`.

Why is putting a build input in nativeBuildInputs "polluting" it? Using those variables seem more complicated to me. Or am I missing something?

Nit: Commit messages should be wrapped at 72 chars to avoid overlong lines.

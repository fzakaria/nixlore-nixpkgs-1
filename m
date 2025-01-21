From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.9.0 -> 2.9.1
Date: Tue, 21 Jan 2025 22:53:46 +0000
Message-ID: <375655.c2605904832@nixpkgs.nixlore.dev>
In-Reply-To: <375655@nixpkgs.nixlore.dev>
References: <375655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375655#issuecomment-2605904832
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd whoops. sorry, meant to run it again before uploading. The following test is flaky on my machine:
```
> FAILED tests/checker/test_http.py::TestHttp::test_html_internet - AssertionError: http://localhost:61183/tests/checker/data/http_slash.html
```

but after running nixpkgs-review again, it clears up

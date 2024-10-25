From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] step-ca: 0.27.2 -> 0.27.5
Date: Fri, 25 Oct 2024 09:18:13 +0000
Message-ID: <351065.r2394713414@nixpkgs.nixlore.dev>
In-Reply-To: <351065@nixpkgs.nixlore.dev>
References: <351065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351065#pullrequestreview-2394713414
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The step-ca (integrated) tests fail on x86_64-linux

```
--- FAIL: Test_newHTTPClient (0.02s)
    --- FAIL: Test_newHTTPClient/SystemCertPool (0.00s)
        http_client_test.go:71:
                Error Trace:    /build/source/authority/http_client_test.go:71
                Error:          Received unexpected error:
                                Get "https://smallstep.com": dial tcp: lookup smallstep.com on [::1]:53: read udp [::1]:41573->[::1]:53: read: connection refused
                Test:           Test_newHTTPClient/SystemCertPool
FAIL
FAIL    github.com/smallstep/certificates/authority     0.420s
FAIL
```

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emitter: init at 3.1
Date: Thu, 20 Feb 2025 15:08:10 +0000
Message-ID: <383665.c2671781213@nixpkgs.nixlore.dev>
In-Reply-To: <383665@nixpkgs.nixlore.dev>
References: <383665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383665#issuecomment-2671781213
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 383665`
> ### `x86_64-linux`
> ❌ 1 package failed to build:

```
> ok         github.com/emitter-io/emitter/internal/event/crdt       0.030s
       > ok      github.com/emitter-io/emitter/internal/message  0.307s
       > --- FAIL: TestNewClient (0.00s)
       >     http_test.go:50:
       >          Error Trace:    /build/source/internal/network/http/http_test.go:50
       >            Error:          Expected value not to be nil.
       >          Test:           TestNewClient
       >     http_test.go:51:
       >            Error Trace:    /build/source/internal/network/http/http_test.go:51
       >            Error:          Received unexpected error:
       >                             lookup google.com on [::1]:53: read udp [::1]:33291->[::1]:53: read: connection refused
       >                Test:           TestNewClient
       >     http_test.go:50:
       >            Error Trace:    /build/source/internal/network/http/http_test.go:50
       >            Error:          Expected value not to be nil.
       >          Test:           TestNewClient
       >     http_test.go:51:
       >            Error Trace:    /build/source/internal/network/http/http_test.go:51
       >            Error:          Received unexpected error:
       >                             lookup google.com on [::1]:53: read udp [::1]:48613->[::1]:53: read: connection refused
       >                Test:           TestNewClient
       > 2025/02/20 15:06:38 http: superfluous response.WriteHeader call from github.com/emitter-io/emitter/internal/network/http.(*handler2).ServeHTTP (http_test.go:124)
       > FAIL
       > FAIL    github.com/emitter-io/emitter/internal/network/http     0.008s
       > FAIL
```

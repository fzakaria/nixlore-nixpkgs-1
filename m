From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-language-server: init at 0.3.4
Date: Tue, 15 Apr 2025 03:21:06 +0000
Message-ID: <398544.c2803655036@nixpkgs.nixlore.dev>
In-Reply-To: <398544@nixpkgs.nixlore.dev>
References: <398544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398544#issuecomment-2803655036
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i get tests failure 

```
error: builder for '/nix/store/if1h35mp8z8bkrbn0zb17x846g03gmzv-docker-language-server-0.3.4.drv' failed with exit code 1;
       last 25 log lines:
       >             Error Trace:    github.com/docker/docker-language-server/internal/scout/service_test.go:128
       >             Error:          Not equal:
       >                              expected: 3
       >                             actual  : 0
       >             Test:           TestCalculateDiagnostics/outdated_alpine:3.16.1_(removed)
       >
       > === FAIL: internal/scout TestCalculateDiagnostics/outdated_alpine:3.16.1_(scan=true) (0.00s)
       >     service_test.go:128:
       >                 Error Trace:    github.com/docker/docker-language-server/internal/scout/service_test.go:128
       >             Error:          Not equal:
       >                              expected: 3
       >                             actual  : 0
       >             Test:           TestCalculateDiagnostics/outdated_alpine:3.16.1_(scan=true)
       >
       > === FAIL: internal/scout TestCalculateDiagnostics (0.00s)
       >
       > === FAIL: internal/scout TestGetHovers/hovers_combined (0.00s)
       >     service_test.go:158:
       >           Error Trace:    github.com/docker/docker-language-server/internal/scout/service_test.go:158
       >             Error:          Expected nil, but got: &fmt.wrapError{msg:"failed to send HTTP request: Post \"https://api.scout.docker.com/v1/language-gateway/image\": dial tcp: lookup api.scout.docker.com on [::1]:53: read udp [::1]:55080->[::1]:53: read: connection refused", err:(*url.Error)(0xc00019bb30)}
       >          Test:           TestGetHovers/hovers_combined
       >
       > === FAIL: internal/scout TestGetHovers (0.00s)
       >
       > DONE 353 tests, 1 skipped, 8 failures in 7.057s
       For full logs, run:
         nix log /nix/store/if1h35mp8z8bkrbn0zb17x846g03gmzv-docker-language-server-0.3.4.drv
error: 1 dependencies of derivation '/nix/store/wyxvzfwykb6wlv389nyb56mjldynp0r5-review-shell.drv' failed to build
```

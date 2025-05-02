From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noti: Migrate and refactor
Date: Fri, 02 May 2025 07:30:55 +0000
Message-ID: <402696.c2846557206@nixpkgs.nixlore.dev>
In-Reply-To: <402696@nixpkgs.nixlore.dev>
References: <402696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402696#issuecomment-2846557206
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running phase: checkPhase
--- FAIL: TestNoti (0.01s)
    --- FAIL: TestNoti/dry_run (0.00s)
        integration_test.go:53: fork/exec ../out/noti: no such file or directory
        integration_test.go:58: Unexpected queued notifications
        integration_test.go:59:
    --- FAIL: TestNoti/pwatch (0.01s)
        integration_test.go:89: noti: fork/exec ../out/noti: no such file or directory
        integration_test.go:90:
FAIL
FAIL    github.com/variadico/noti/integration   0.153s
FAIL
```

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noti: Migrate and refactor
Date: Fri, 02 May 2025 17:03:35 +0000
Message-ID: <402696.c2847697100@nixpkgs.nixlore.dev>
In-Reply-To: <402696@nixpkgs.nixlore.dev>
References: <402696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402696#issuecomment-2847697100
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests still fail:
```
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
--- FAIL: TestNoti (0.00s)
    --- FAIL: TestNoti/show_version (0.00s)
        integration_test.go:29: fork/exec ../out/noti: no such file or directory
        integration_test.go:34:
        integration_test.go:35: Missing 'noti version'
        integration_test.go:38:
        integration_test.go:39: Missing name of latest version
        integration_test.go:42:
        integration_test.go:43: Missing latest download link
    --- FAIL: TestNoti/dry_run (0.00s)
        integration_test.go:53: fork/exec ../out/noti: no such file or directory
        integration_test.go:58: Unexpected queued notifications
        integration_test.go:59:
    --- FAIL: TestNoti/pwatch (0.00s)
        integration_test.go:89: noti: fork/exec ../out/noti: no such file or directory
        integration_test.go:90:
FAIL
FAIL    github.com/variadico/noti/integration   0.002s
FAIL
```

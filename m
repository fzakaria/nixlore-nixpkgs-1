From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flytectl: init at 0.9.1
Date: Sun, 03 Nov 2024 13:03:42 +0000
Message-ID: <318292.r2411848671@nixpkgs.nixlore.dev>
In-Reply-To: <318292@nixpkgs.nixlore.dev>
References: <318292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318292#pullrequestreview-2411848671
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests fail
```
--- FAIL: TestSelfUpgradeRollback (0.00s)
    --- FAIL: TestSelfUpgradeRollback/Successful_rollback (0.00s)
        upgrade_test.go:141:
                Error Trace:    /build/source/flytectl/cmd/upgrade/upgrade_test.go:141
                Error:          Expected nil, but got: &errors.errorString{s:"flytectl backup doesn't exist. Rollback is not possible"}
                Test:           TestSelfUpgradeRollback/Successful_rollback
FAIL    github.com/flyteorg/flyte/flytectl/cmd/upgrade  0.134s
FAIL
```

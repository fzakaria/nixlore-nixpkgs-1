From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 12:49:12 +0000
Message-ID: <402086.c2835136856@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2835136856
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> Task :pkl-core:test
Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8

api > releaseModule.pkl FAILED
    Changed content at line 11:
    expecting:
      ["    true"]
    but was:
      ["    false"]
        at app//org.pkl.commons.test.SnippetOutcome.failWithDiff(FileTestUtils.kt:120)
        at app//org.pkl.commons.test.SnippetOutcome.check(FileTestUtils.kt:107)
        at app//org.pkl.commons.test.InputOutputTestEngine$InputFileNode.execute(InputOutputTestEngine.kt:170)
        at app//org.pkl.commons.test.InputOutputTestEngine$InputFileNode.execute(InputOutputTestEngine.kt:152)
```

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glaze: init at 4.0.0
Date: Fri, 08 Nov 2024 08:20:05 +0000
Message-ID: <351455.r2423036337@nixpkgs.nixlore.dev>
In-Reply-To: <351455@nixpkgs.nixlore.dev>
References: <351455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351455#pullrequestreview-2423036337
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg reports a test failure
```
       > The following tests FAILED:
       >    11 - json_test (Failed)
       >        12 - json_test_non_null (Failed)
       > Errors while running CTest
       > make: *** [Makefile:91: test] Error 8
```

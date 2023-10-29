From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: provide a global timeout
Date: Sun, 29 Oct 2023 06:41:42 +0000
Message-ID: <262839.rc1375378198@nixpkgs.nixlore.dev>
In-Reply-To: <262839.patch.d4d7550108e4@nixpkgs.nixlore.dev>
References: <262839@nixpkgs.nixlore.dev> <262839.patch.d4d7550108e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262839#discussion_r1375378198
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -144,6 +151,10 @@ def test_script(self) -> None:
>  
>      def run_tests(self) -> None:
>          """Run the test script (for non-interactive test runs)"""
> +        rootlog.info(
> +            f"Test will timeout and terminate in {self.global_timeout} seconds"

```suggestion
            f"Test will time out and terminate in {self.global_timeout} seconds"
```

verb

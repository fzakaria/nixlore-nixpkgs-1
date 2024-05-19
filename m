From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackql: init at 0.5.643
Date: Sun, 19 May 2024 21:12:00 +0000
Message-ID: <312426.rc1606103486@nixpkgs.nixlore.dev>
In-Reply-To: <312426.patch.af9c962bec23@nixpkgs.nixlore.dev>
References: <312426@nixpkgs.nixlore.dev> <312426.patch.af9c962bec23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312426#discussion_r1606103486
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackql/package.nix b/pkgs/by-name/st/stackql/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  # Don't run checks because of the following failure in sandbox
> +  # --- FAIL: TestSelectComputeDisksOrderByCrtTmstpAsc (0.01s)
> +  # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
> +  doCheck = false;
> +
> +  passthru.tests.version = testers.testVersion {

```
 > Version string '0.5.643' not found!
       > The output was:
       > stackql v0.5.643  (v0.5.643)
       > BuildDate: 2024-05-15T07:51:52Z
       > https://stackql.io
       For full logs, run 'nix log /nix/store/9vir2jd5b3k6n9f5ycxpx07k84b3k4dq-stackql-0.5.643-test-version.drv'.
```

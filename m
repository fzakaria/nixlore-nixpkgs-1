From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] step-ca: 0.28.3 -> 0.28.4
Date: Sat, 26 Jul 2025 18:21:04 +0000
Message-ID: <425182.c3122198474@nixpkgs.nixlore.dev>
In-Reply-To: <425182@nixpkgs.nixlore.dev>
References: <425182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425182#issuecomment-3122198474
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
azure_test.go:460: error 'error getting azure environment:
    error getting azure instance environment, are you in a Azure VM?:
    Get "http://127.0.0.1:49344/metadata/instance/compute/azEnvironment?api-version=2021-02-01&format=text":
    dial tcp 127.0.0.1:49344: connect: operation not permitted' not expected
```
Not sure why this is failing on darwin, `__darwinAllowLocalNetworking = true;` is set.

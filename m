From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumiPackages.pulumi-yaml: init at 1.26.1
Date: Wed, 14 May 2025 23:06:04 +0000
Message-ID: <406932.r2841699975@nixpkgs.nixlore.dev>
In-Reply-To: <406932@nixpkgs.nixlore.dev>
References: <406932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406932#pullrequestreview-2841699975
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

also add darwinAllowLocalNetworking
```
> Building subPackage ./cmd/pulumi-converter-yaml
       > Building subPackage ./cmd/pulumi-language-yaml
       > Running phase: checkPhase
       > ok        github.com/pulumi/pulumi-yaml/cmd/pulumi-language-yaml  0.700s [no tests to run]
       > ok     github.com/pulumi/pulumi-yaml/pkg/pulumiyaml    1.301s
       > ok       github.com/pulumi/pulumi-yaml/pkg/pulumiyaml/ast        0.356s
       > panic: could not start engine service: failed to listen on TCP port ':0': listen tcp 127.0.0.1:0: bind: operation not permitted
```

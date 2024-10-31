From: "saiintbrisson" <saiintbrisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.122.0 -> 3.137.0
Date: Thu, 31 Oct 2024 12:11:49 +0000
Message-ID: <352221.c2449700476@nixpkgs.nixlore.dev>
In-Reply-To: <352221@nixpkgs.nixlore.dev>
References: <352221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352221#issuecomment-2449700476
X-GitHub-Login: saiintbrisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes sure, here it is:
> 
> ```shell
> --- FAIL: TestPulumiNewSetsTemplateTag (0.01s)
>     --- FAIL: TestPulumiNewSetsTemplateTag/typescript (0.01s)
>         new_test.go:1121: 
>                 Error Trace:    /build/pulumi/pkg/cmd/pulumi/new_test.go:1121
>                 Error:          Received unexpected error:
>                                 cloning templates repo: Get "https://github.com/pulumi/templates.git/info/refs?service=>
>                 Test:           TestPulumiNewSetsTemplateTag/typescript
>         new_acceptance_test.go:254: 
>                 Error Trace:    /build/pulumi/pkg/cmd/pulumi/new_acceptance_test.go:254
>                                                         /build/pulumi/pkg/cmd/pulumi/new_test.go:1123
>                 Error:          Received unexpected error:
>                                 no Pulumi.yaml project file found (searching upwards from /build/TestPulumiNewSetsTempl>
>                 Test:           TestPulumiNewSetsTemplateTag/typescript
> panic: fatal: A precondition has failed for path: must not be empty [recovered]
>         panic: fatal: A precondition has failed for path: must not be empty
> ```

It seems like there's more to the right of `cloning templates repo: Get "https://github.com/pulumi/templates.git/info/refs?service=>`. I was unable to reproduce the error here.

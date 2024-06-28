From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark: 9.1.4 -> 9.12.0
Date: Fri, 28 Jun 2024 11:23:42 +0000
Message-ID: <317052.r2147689411@nixpkgs.nixlore.dev>
In-Reply-To: <317052@nixpkgs.nixlore.dev>
References: <317052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317052#pullrequestreview-2147689411
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
mark> Running phase: checkPhase
mark> ok        github.com/kovetskiy/mark/pkg/mark      0.081s
mark> ok        github.com/kovetskiy/mark/pkg/mark/attachment   0.006s
mark> --- FAIL: TestExtractMermaidImage (0.00s)
mark>     --- FAIL: TestExtractMermaidImage/example (0.00s)
mark>         mermaid_test.go:35: 
mark>                   Error Trace:    /build/source/pkg/mark/mermaid/mermaid_test.go:35
mark>                   Error:          Received unexpected error:
mark>                                   exec: "google-chrome": executable file not found in $PATH
mark>                   Test:           TestExtractMermaidImage/example
mark>                   Messages:       processMermaidLocally(example, graph TD;
mark>                                    A-->B;)
mark> FAIL
mark> FAIL	github.com/kovetskiy/mark/pkg/mark/mermaid	0.010s
```

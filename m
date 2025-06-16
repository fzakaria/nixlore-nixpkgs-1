From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-ssm-agent: 3.3.2299.0 -> 3.3.2958.0
Date: Mon, 16 Jun 2025 21:25:45 +0000
Message-ID: <410381.c2978199177@nixpkgs.nixlore.dev>
In-Reply-To: <410381@nixpkgs.nixlore.dev>
References: <410381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410381#issuecomment-2978199177
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 410381`
Commit: `1f456b8ce55501559a3cd6e9fa1e84b2f225e2fc`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- amazon-ssm-agent

---

Error logs: `aarch64-darwin`

amazon-ssm-agent
<pre>Testing red hat
Testing darwin
FAIL
FAIL	github.com/aws/amazon-ssm-agent/agent/updateutil	0.333s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateconstants	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateinfo	0.266s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateinfo/mocks	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updatemanifest	0.259s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updatemanifest/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/bottlerocket	0.190s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/mocks	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/staticpie	0.274s
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updates3util	3.822s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updates3util/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/version	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/version/versiongenerator	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/versionutil	0.201s
FAIL
make: *** [makefile:424: --quick-integtest] Error 1</pre>

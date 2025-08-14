From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-ssm-agent: 3.3.2299.0 -> 3.3.2958.0
Date: Thu, 14 Aug 2025 19:56:17 +0000
Message-ID: <410381.c3189707226@nixpkgs.nixlore.dev>
In-Reply-To: <410381@nixpkgs.nixlore.dev>
References: <410381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410381#issuecomment-3189707226
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 410381`
Commit: `ade42b84cd8ddb6d89bd0182dd86f179cee791d3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- amazon-ssm-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- amazon-ssm-agent

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- amazon-ssm-agent

---

Error logs: `x86_64-linux`

amazon-ssm-agent
<pre>?   	github.com/aws/amazon-ssm-agent/agent/update/tester/common/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/update/tester/testcases	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/update/updater	16.087s
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil	0.098s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateconstants	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateinfo	0.069s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateinfo/mocks	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updatemanifest	0.047s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updatemanifest/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/bottlerocket	0.028s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/mocks	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/staticpie	0.069s
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updates3util	3.623s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updates3util/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/version	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/version/versiongenerator	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/versionutil	0.013s
FAIL
make: *** [makefile:424: --quick-integtest] Error 1</pre>

---

Error logs: `x86_64-darwin`

amazon-ssm-agent
<pre>Testing red hat
Testing darwin
FAIL
FAIL	github.com/aws/amazon-ssm-agent/agent/updateutil	0.825s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateconstants	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateinfo	0.600s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateinfo/mocks	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updatemanifest	0.570s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updatemanifest/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/bottlerocket	0.453s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/mocks	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/staticpie	0.624s
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updates3util	4.246s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updates3util/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/version	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/version/versiongenerator	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/versionutil	0.412s
FAIL
make: *** [makefile:424: --quick-integtest] Error 1</pre>

---

Error logs: `aarch64-darwin`

amazon-ssm-agent
<pre>Testing red hat
Testing darwin
FAIL
FAIL	github.com/aws/amazon-ssm-agent/agent/updateutil	0.469s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateconstants	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateinfo	0.185s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateinfo/mocks	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updatemanifest	0.182s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updatemanifest/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/bottlerocket	0.174s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/mocks	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updateprecondition/staticpie	0.238s
ok  	github.com/aws/amazon-ssm-agent/agent/updateutil/updates3util	3.928s
?   	github.com/aws/amazon-ssm-agent/agent/updateutil/updates3util/mocks	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/version	[no test files]
?   	github.com/aws/amazon-ssm-agent/agent/version/versiongenerator	[no test files]
ok  	github.com/aws/amazon-ssm-agent/agent/versionutil	0.284s
FAIL
make: *** [makefile:424: --quick-integtest] Error 1</pre>

From: "mathstlouis" <mathstlouis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: versionCheckHook messed up with colored ascii art?
Date: Mon, 11 Nov 2024 13:51:59 +0000
Message-ID: <355114.c2468231153@nixpkgs.nixlore.dev>
In-Reply-To: <355114@nixpkgs.nixlore.dev>
References: <355114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355114#issuecomment-2468231153
X-GitHub-Login: mathstlouis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry my mistake. It looks like 'kubectl-testkube version' runs an https call to 'https://api.github.com/repos/kubeshop/testkube/releases/latest' and fails when unreachable, not displaying current version.
Not a nix bug. Closing the issue.

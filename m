From: "shalberd" <shalberd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-toolsai.jupyter: patch to avoid writing to read-only store
Date: Fri, 01 Mar 2024 07:59:59 +0000
Message-ID: <266634.c1972699357@nixpkgs.nixlore.dev>
In-Reply-To: <266634@nixpkgs.nixlore.dev>
References: <266634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266634#issuecomment-1972699357
X-GitHub-Login: shalberd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work.
I think sometime later in the process, I also got the error message not just related to `temp` relative to the extensions dir, but also `tmp` relative to the extensions dir. Just noting this here in case someone reads it later.
The workaround softlink idea here for Linux, in our case airgapped Code Server with an extensions dir non-writable, used in kubeflow notebooks / Openshift Open Data Hub containers, is great.

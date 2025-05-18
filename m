From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Sun, 18 May 2025 07:36:37 +0000
Message-ID: <402019.c2888831713@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#issuecomment-2888831713
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I also squash the commits for depthai-data and depthai-core`?

Nope! These are different packages and should keep their separate commits. The individual commits for each package probably should be squashed into one commit per package, but this is no means a requirement. See #347586

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-policy-agent on aarch64-linux
Date: Sat, 22 Mar 2025 20:53:37 +0000
Message-ID: <390371.c2745675153@nixpkgs.nixlore.dev>
In-Reply-To: <390371@nixpkgs.nixlore.dev>
References: <390371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390371#issuecomment-2745675153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be a race condition but I would be fine with just conditional ignoring the test unless it is flaky.

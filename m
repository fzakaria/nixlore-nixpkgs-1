From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Sat, 02 Aug 2025 05:34:09 +0000
Message-ID: <425191.c3146240941@nixpkgs.nixlore.dev>
In-Reply-To: <425191@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#issuecomment-3146240941
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should at least remove it from the list of "OK values" in the error message.

Addressed. 

> I'd say we could still consider disallowing `null` from being allowed, but not sure.

I also think we should enforce this, but not sure about how to implement for a smooth transition experience.

Should we backport the backward-compatible part of this change, and enforce the new rule in a separate commit?

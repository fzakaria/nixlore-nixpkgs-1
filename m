From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix installing extensions externally
Date: Tue, 07 May 2024 05:53:18 +0000
Message-ID: <309672.c2097502596@nixpkgs.nixlore.dev>
In-Reply-To: <309672@nixpkgs.nixlore.dev>
References: <309672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309672#issuecomment-2097502596
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This used to be the cause by default, but a relatively recent change to Python packaging (likely [6c85fff](https://github.com/NixOS/nixpkgs/commit/6c85fff302615c62bf4f632bca661bc48298b0a3), as identified in other issues) removed it.

I think the reason why pip is missing could also be https://github.com/NixOS/nixpkgs/pull/276695/commits/aacf05daec3141ce2bb34fd7c021a86401ac8c51. Previously we would just wrap the binary with the path of our build environment, which likely contains pip.

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Tue, 17 Dec 2024 00:26:00 +0000
Message-ID: <347194.c2547231760@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2547231760
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Combining https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1821538605 and https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1821547732, your suggestions would be:
1. Preserve the behaviour of `pytestFlagsArray` and `unittestFlagsArray` when `__structuredAttrs = false`.
2. Add flags `pytestFlags` and `unittestFlags` as the new and conforming interfaces.
3. Unify everything else and break backward compatibility as needed.

Is that right?

I'll go ahead and proceed if such an amount of backward compatibility is acceptable.

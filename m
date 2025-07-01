From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] apko: 0.27.9 -> 0.29.1
Date: Tue, 01 Jul 2025 16:18:36 +0000
Message-ID: <421282.r2976053030@nixpkgs.nixlore.dev>
In-Reply-To: <421282@nixpkgs.nixlore.dev>
References: <421282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421282#pullrequestreview-2976053030
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- 0.27.9 -> 0.29.0
- Use finalAttrs
- Reduce use of with lib
- Move to by-name and remove from all-packages
- Skip tests on darwin

This should be separate commits for each logical unit, as per our contributing guidelines. Please also add the reason for disabling the unit tests on darwin to the commit message body.


https://github.com/NixOS/nixpkgs/blob/88f45f110b80aa3ea6b2e3fb3c168984e47e296a/CONTRIBUTING.md#commit-conventions

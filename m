From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helm-sops: init at 20250205-1
Date: Wed, 09 Apr 2025 00:12:17 +0000
Message-ID: <392643.r2751648945@nixpkgs.nixlore.dev>
In-Reply-To: <392643@nixpkgs.nixlore.dev>
References: <392643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392643#pullrequestreview-2751648945
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR looks better and is getting close. 

This PR should be split into two commits. One introducing your maintainer and then the one introducing helm-sops.
"maintainer: add mrupnikm"

Optionally you can also move the recursive attrset to finalAttrs, https://github.com/awwpotato/nixpkgs/blob/b4d398b409070a76f0312ae7d351c03c7e85fb52/pkgs/by-name/qu/quesoglc/package.nix here is an example, it just makes evaluation faster.

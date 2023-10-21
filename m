From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trust-dns: 0.23.0 -> 0.24.0
Date: Sat, 21 Oct 2023 06:53:03 +0000
Message-ID: <262466.r1691202956@nixpkgs.nixlore.dev>
In-Reply-To: <262466@nixpkgs.nixlore.dev>
References: <262466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262466#pullrequestreview-1691202956
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this version bump changes the main binary name from `trust-dns` to `hickory-dns`, so this PR as-is would break the trust-dns module. related: <https://github.com/NixOS/nixpkgs/pull/262268>

From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipa: fix proper hostname handling
Date: Sat, 04 Oct 2025 11:37:48 +0000
Message-ID: <274560.r3301781558@nixpkgs.nixlore.dev>
In-Reply-To: <274560@nixpkgs.nixlore.dev>
References: <274560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274560#pullrequestreview-3301781558
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The default ipa-client-install also configured the fqdn in the host option.

@patryk4815 could you resolve the conflicts? (The timeserver change was already made in a different PR.)

Reviewed-by: MarcelCoding <MarcelCoding@users.noreply.github.com>

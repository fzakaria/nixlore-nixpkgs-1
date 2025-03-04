From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kstars: downgrade eigen
Date: Tue, 04 Mar 2025 14:23:03 +0000
Message-ID: <386939.r2657784521@nixpkgs.nixlore.dev>
In-Reply-To: <386939@nixpkgs.nixlore.dev>
References: <386939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386939#pullrequestreview-2657784521
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, but I wonder if the original eigen update (#364362) should be reverted and replaced with a override in onnxruntime instead.

Reviewed-by: returntoreality <returntoreality@users.noreply.github.com>

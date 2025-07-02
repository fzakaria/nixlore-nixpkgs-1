From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Wed, 02 Jul 2025 06:24:37 +0000
Message-ID: <420043.c3026608959@nixpkgs.nixlore.dev>
In-Reply-To: <420043@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#issuecomment-3026608959
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed review! I copied most of the descriptions from the man pages, but it is entirely fair to adjust them to our style of documentation that is properly searchable and readable.

I can try the assertion (though the logic will get awkward). Making the default plugins introspectable is more complex, not sure how to approach that yet.

From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: update vulnerability description
Date: Mon, 02 Sep 2024 03:37:59 +0000
Message-ID: <338006.c2323750309@nixpkgs.nixlore.dev>
In-Reply-To: <338006@nixpkgs.nixlore.dev>
References: <338006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338006#issuecomment-2323750309
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wording in this PR seems much stronger than upstream's statements to me:

> Upstream [...] has stated that the library should not be used going forward

vs.

> Given the above, in the context of Matrix, libolm is currently safe to use in a practical sense (with the above caveats). However, we strongly encourage all app developers to chart a path away from libolm in favour of vodozemac.

I definitely don't see this as implying that they expect distributors or end users to take action, and marking the packages as vulnerable has the IMO fairly severe consequence of resulting in them not being built by Hydra.

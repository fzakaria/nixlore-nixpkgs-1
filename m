From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] odoo: fix tests and update
Date: Wed, 25 Sep 2024 12:35:48 +0000
Message-ID: <344173.c2373964331@nixpkgs.nixlore.dev>
In-Reply-To: <344173@nixpkgs.nixlore.dev>
References: <344173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344173#issuecomment-2373964331
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phanirithvij I currently don't have any odoo install to test, but since the tests also check if the odoo instance responds to requests after starting it also checks (a bit) of the runtime stuff.

Shouldn't cause any big breakage.

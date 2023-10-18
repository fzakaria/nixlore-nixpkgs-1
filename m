From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ssm-agent: rename from ssm-agent
Date: Wed, 18 Oct 2023 03:59:30 +0000
Message-ID: <261722.c1767598882@nixpkgs.nixlore.dev>
In-Reply-To: <261722@nixpkgs.nixlore.dev>
References: <261722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261722#issuecomment-1767598882
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 Hello, thanks for the review!

> Just for context' sake, do you happen to know why it wasn't prefixed with `amazon-` in the first place?

No, I don't know why it wasn't prefixed with `amazon-` in the first place.

Looks like this has always been the case and the pname was already inconsistent with the package attribute name when it was created: https://github.com/nixos/nixpkgs/commit/4c0aae964c9e8d3f3e9361583a88c9c4561f6895

> Did upstream undergo a name change or something?

No, looks like the package has always been called `amazon-ssm-agent` on the upstream side: 
https://github.com/aws/amazon-ssm-agent/tree/v2.0.633.0

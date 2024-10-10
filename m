From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odoo: fix tests and update to 18.0
Date: Thu, 10 Oct 2024 21:03:22 +0000
Message-ID: <346397.c2406033395@nixpkgs.nixlore.dev>
In-Reply-To: <346397@nixpkgs.nixlore.dev>
References: <346397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346397#issuecomment-2406033395
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Should we remove odoo 15 or still keep it?

Given that odoo is now at version 18 I'd say we should drop it on master. I think that's a breaking change according to releease scheudle? In that case we can simply drop it after release branch-off.

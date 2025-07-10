From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck-cli: fix missing `java.logging` module
Date: Thu, 10 Jul 2025 13:14:05 +0000
Message-ID: <423987.r3005644555@nixpkgs.nixlore.dev>
In-Reply-To: <423987@nixpkgs.nixlore.dev>
References: <423987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423987#pullrequestreview-3005644555
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi,

More secure approach.
https://github.com/NixOS/nixpkgs/pull/424017

I don't like the idea of ​​breaking an app.
And of not being future-proof.
As it stands, it's not an approach i can validate.
I think the best thing is indeed to switch to JRE.
Because it's a good initiative you've initiated.

Unfortunately, the standard JRE i proposed was rejected.
So i prefer to use the precautionary principle.
Because this is an application for production use.

Best Regards
PS: Overall, you've done a very good job.

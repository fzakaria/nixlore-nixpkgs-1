From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xf86videovmware: fix 3d support with mesa
Date: Wed, 26 Mar 2025 21:15:33 +0000
Message-ID: <392492.c2755764284@nixpkgs.nixlore.dev>
In-Reply-To: <392492@nixpkgs.nixlore.dev>
References: <392492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392492#issuecomment-2755764284
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Did you make some progress? 

I actually found another missing feature of the modesetting driver😄: it does not support to use multiple monitors (e.g. the cycle monitor feature or xinerama as the xf86videovmware driver calls it).

So that brings me back to the original question: What is the downside of continuing supporting the DDX for now?
As far as I can tell, it means one more enabled boolean flag for mesa and one more mesa build through the buildInput for the xf86videovmware package.

Can you live with that? Or what do you need so that you could live with supporting this DDX? Do you want to bring more people in to discuss this?

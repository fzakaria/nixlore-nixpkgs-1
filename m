From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Tue, 17 Sep 2024 21:07:10 +0000
Message-ID: <342633.c2356937489@nixpkgs.nixlore.dev>
In-Reply-To: <342633@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#issuecomment-2356937489
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering whether something could/should be done to ensure we can order attributes properly and still have control of the parent node? With the current implementation, it seems like you can either ensure the order of the child attributes by choosing to use a list, or you can use unordered attributes and be allowed to set "@ asdf" (sorry, accidentally pinged this user...) and "#asdf" properties.

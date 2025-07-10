From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Add necessary details to understand dep propagation
Date: Thu, 10 Jul 2025 16:33:46 +0000
Message-ID: <423954.c3058160554@nixpkgs.nixlore.dev>
In-Reply-To: <423954@nixpkgs.nixlore.dev>
References: <423954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423954#issuecomment-3058160554
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm looking for in a review: 
- are the definitions i added correct? i got them wrong at least once while writing them but i think they're right now
- if you read this section with some patience, does it make sense? is there anything missing? 

  there's definitely more prose that should be rewritten to make it feel a little less like it's necessary to understand particular university level math (which i was not taught in my degree!) to understand how propagation works. i think that can be done in a follow-up now that the math can hopefully be made sense of.

  also, there's an editing pass i can see being helpful to make this more in the style of explaining the principles of why it's like this first and then explaining how it works. that's also out of scope. can be done later.

If both of these are true, I am inclined to just merge this as an incremental improvement allowing further editing.

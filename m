From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Thu, 13 Jun 2024 18:36:26 +0000
Message-ID: <318511.c2166525728@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2166525728
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I'm wrong, but updating to Vicuña breaks _running_ any package using the popular Azure Core .NET library, including third-party packages that we have no control over, even ones that might've ran perfectly fine for years without changes. So even if we had patches for Nixpkgs (which we don't yet, and it [might be tricky](https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2158886489) and take a while), _every_ use site would have to update their Nixpkgs pin to fix it too.

On the other hand, we can save this trouble for so many users with this inconsequential _one-character_ change on our side. Yes, there's multiple solutions (there always is), but there's also tradeoffs involved, and in this case they clearly favor this one imo.

And if somebody really wants to have a meaningful impact on language diversity, I recommend investing that energy into localisation support for our documentation and error messages!

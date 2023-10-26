From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: commit header convention for documentation changes
Date: Thu, 26 Oct 2023 11:26:48 +0000
Message-ID: <263059.c1780928943@nixpkgs.nixlore.dev>
In-Reply-To: <263059@nixpkgs.nixlore.dev>
References: <263059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263059#issuecomment-1780928943
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a need for formatted commit headers on documentation? I understand the one about packages and modules because it helps a bit with dissecting. But what else exactly would we need commit headers for? To filter for reviews we have labels, some of which are automated. So far I see no benefit but only additional overhead and some potential for nit-picky comments.

That said, I'm not against the direction of the change if others want it, as long as the rationale is clarified and encoded in the commit message. I'd just suggest refactoring the template here because it's getting messy and hard to decode.

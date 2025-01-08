From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.05 -> 17.06
Date: Wed, 08 Jan 2025 13:02:51 +0000
Message-ID: <372044.c2577622018@nixpkgs.nixlore.dev>
In-Reply-To: <372044@nixpkgs.nixlore.dev>
References: <372044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372044#issuecomment-2577622018
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> balatro

lol I wasn't expecting to see that in the list

I wonder if there's a good way to tell `nixpkgs-review` to avoid packages which depend on `requireFile`

---

Would you mind running those failures via https://github.com/nix-community/hydra-check ?
If they're already failing I think we can get this merged

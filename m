From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: listen to all ipv6 when enabled
Date: Sun, 22 Jun 2025 14:42:48 +0000
Message-ID: <418904.c2994254242@nixpkgs.nixlore.dev>
In-Reply-To: <418904@nixpkgs.nixlore.dev>
References: <418904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418904#issuecomment-2994254242
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, before I made the change all my requests went to the default server. After I made the change (and no other changes) I was correctly routed. I understand that theoretically they are the same but I cannot see what else would have changed this.

From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Mon, 07 Apr 2025 21:39:42 +0000
Message-ID: <396769.c2784692088@nixpkgs.nixlore.dev>
In-Reply-To: <396769@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#issuecomment-2784692088
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i have now tried to build the packetdeclaration with the `(finalAttrs: )` pattern and i didn't like it that much. I especially don't like the fact that I can no longer use previously defined variables in the rest of the packet declaration. I will probably not do it this way again.

From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Tue, 24 Oct 2023 18:19:31 +0000
Message-ID: <262401.c1777786055@nixpkgs.nixlore.dev>
In-Reply-To: <262401@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#issuecomment-1777786055
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @wlallemand, thank you so much for chiming in!

My current patch changes our default to QuicTLS as it is OpenSSL 3.X right now.
Thank you for confirming that it does result in a full-featured HAProxy with QUIC!
Perhaps changing back to OpenSSL 3.X after the next 2.8.4 release is something to consider.

This patch also allows one to optionally switch to a different implementation, like WolfSSL, but it won't be the default for a long time. I abandoned that idea pretty "quicly". ;)

But I will remove BoringSSL as an option in this patch, good to know that it is not something you really work on anymore!

Thank you so much!

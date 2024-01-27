From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sat, 27 Jan 2024 16:24:03 +0000
Message-ID: <270727.c1913241959@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1913241959
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because the generated dump contains duplicates

I don't see any duplicates in the dump. The dump has to explicitly list the directories first if that's what you mean. But that's intended.

I wonder, however, why there are two slashes in front of X11.

Can you share a config that produces this behaviour?

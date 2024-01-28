From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sun, 28 Jan 2024 00:16:29 +0000
Message-ID: <270727.c1913381520@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1913381520
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyabinary @oluceps you're errors both stem from some third party dependency hooking into the `activationScripts`, expecting the `users` script to exist. This then of course fails. The third party tools need to interoperate with the new perlless mechanisms to work.

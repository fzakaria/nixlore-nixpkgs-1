From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: drop mailerUseSendmail option and use PROTOCOL as an indication instead
Date: Sat, 28 Jun 2025 17:50:45 +0000
Message-ID: <384582.c3015923500@nixpkgs.nixlore.dev>
In-Reply-To: <384582@nixpkgs.nixlore.dev>
References: <384582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384582#issuecomment-3015923500
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that `lib.types.enum` in `mailer.PROTOCOL` does not work. This variant does not cause error:

No, everything is fine. Forgot to apply PR on the test server.

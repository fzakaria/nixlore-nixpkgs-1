From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix patch compiler errors
Date: Sat, 17 May 2025 16:30:27 +0000
Message-ID: <407740.c2888482521@nixpkgs.nixlore.dev>
In-Reply-To: <407740@nixpkgs.nixlore.dev>
References: <407740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407740#issuecomment-2888482521
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I thought I built it but looking at the shell history, I only built the patch.

I guess we can make the patch generator use bool constants as GLib will always define them.

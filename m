From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mautrix: declares dep on olm as optional but depends unconditionally
Date: Tue, 20 Aug 2024 12:34:50 +0000
Message-ID: <336052.c2298751307@nixpkgs.nixlore.dev>
In-Reply-To: <336052@nixpkgs.nixlore.dev>
References: <336052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336052#issuecomment-2298751307
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw mautrix-whatsapp and mautrix-signal are written in Go these days and I'm not sure about their state.

That said, wouldn't that break the bridge's ability to work with encrypted rooms? If so, I'd like to see this as opt-out at best since I don't think that no encryption is really the better alternative here. Especially if that happens by flipping a switch which usually goes unnoticed by people not following upstream development closely.

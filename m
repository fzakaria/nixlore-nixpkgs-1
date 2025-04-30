From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: incompatible with tablespace usage
Date: Wed, 30 Apr 2025 12:40:30 +0000
Message-ID: <395029.c2841848414@nixpkgs.nixlore.dev>
In-Reply-To: <395029@nixpkgs.nixlore.dev>
References: <395029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395029#issuecomment-2841848414
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 thanks for your response! Indeed I missed the mention in the documentation which explain exactly what I would have needed to know.  I'll close this as I agree that the need for an `extraTablespaces` is not great.

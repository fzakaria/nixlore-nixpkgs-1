From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gettext: 0.21.1 -> 0.22.4
Date: Tue, 16 Jul 2024 12:36:46 +0000
Message-ID: <279197.c2230781873@nixpkgs.nixlore.dev>
In-Reply-To: <279197@nixpkgs.nixlore.dev>
References: <279197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279197#issuecomment-2230781873
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it some more, those last two commits are probably required. IIRC propagating CoreServices means it has to be included in the stdenv’s `allowedRequisites`.

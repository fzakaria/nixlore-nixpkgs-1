From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdepackages.kate: missing icons on non-kde / gnome
Date: Tue, 18 Feb 2025 19:22:41 +0000
Message-ID: <383116.c2666731828@nixpkgs.nixlore.dev>
In-Reply-To: <383116@nixpkgs.nixlore.dev>
References: <383116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383116#issuecomment-2666731828
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's in the generated json... Then maybe it could make sense to have qtsvg in breeze-icons as a propagated dep?

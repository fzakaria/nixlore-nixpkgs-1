From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polkit not responding in GNOME
Date: Sat, 11 May 2024 12:13:06 +0000
Message-ID: <310805.c2105726422@nixpkgs.nixlore.dev>
In-Reply-To: <310805@nixpkgs.nixlore.dev>
References: <310805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310805#issuecomment-2105726422
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the issue was triggered because I use u2f token. I can apply the PR changes without mass rebuild by just patching `pcsclite` used by `libfido` used by `pam_u2f`: https://github.com/jtojnar/nixfiles/commit/7181d7698b169826f57f4daad9ebf2f91525eb20

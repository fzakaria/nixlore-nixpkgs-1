From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdm.passthru.tests.profile
Date: Thu, 12 Sep 2024 07:23:02 +0000
Message-ID: <341300.c2345464818@nixpkgs.nixlore.dev>
In-Reply-To: <341300@nixpkgs.nixlore.dev>
References: <341300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341300#issuecomment-2345464818
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it got broken in GNOME 46 bump (https://gitlab.gnome.org/GNOME/gdm/-/commit/b0f802e36ff948a415bfd2bccaa268b6990515b7) – unfortunately I did not have time to give it thorough review.

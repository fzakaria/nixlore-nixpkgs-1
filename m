From: "alinarielle" <alinarielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unbound: support DNS over QUIC (RFC 9250)
Date: Sun, 22 Jun 2025 11:11:42 +0000
Message-ID: <417917.c2994127941@nixpkgs.nixlore.dev>
In-Reply-To: <417917@nixpkgs.nixlore.dev>
References: <417917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417917#issuecomment-2994127941
X-GitHub-Login: alinarielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and bumping the unbound package to the rev of the commit fixing my issue yielded the same results as before - i'm going through quictls and ngtcp2 to see whether they even define HAVE_SSL_IS_QUIC anymore, but to me this seems like a fuckup on unbound's side since their autoconfig only checks SSL_is_quic, no HAVE_ and fulltext search shows no fix of this inconsistency (though i've never used autoconfig before, so i might be wrong)

![image](https://github.com/user-attachments/assets/1843dd67-df06-4d5e-8085-e9a1244cb088)

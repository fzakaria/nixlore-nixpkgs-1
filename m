From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PAM Password quality] change password allowed using wrong credentials
Date: Wed, 03 Jul 2024 12:30:52 +0000
Message-ID: <287420.c2205966140@nixpkgs.nixlore.dev>
In-Reply-To: <287420@nixpkgs.nixlore.dev>
References: <287420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287420#issuecomment-2205966140
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NotAShelf But without the `pwquality` pam module, the line you mentioned is also included in the `/etc/pam.d/passwd`. Without loading the above configuration the old password is still required, so I'm wondering why you think that this line causes the issue :thinking:

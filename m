From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: Add conffile to gdm-fingerprint
Date: Wed, 30 Jul 2025 17:30:38 +0000
Message-ID: <424733.c3137241523@nixpkgs.nixlore.dev>
In-Reply-To: <424733@nixpkgs.nixlore.dev>
References: <424733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424733#issuecomment-3137241523
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > pam_env.so conffile=/etc/pam/environment readenv=0
> 
> iirc it's provided by the PAM module automatically

You can see other lines in the PAM set it explicitly the `conffile` attribute.
Without it you can see the failure shown in the image.

From: "adtyars" <adtyars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM provides a fingerprint login even if it's disabled via security.pam.services.login.fprintAuth
Date: Mon, 19 Aug 2024 07:30:21 +0000
Message-ID: <335681.c2295857066@nixpkgs.nixlore.dev>
In-Reply-To: <335681@nixpkgs.nixlore.dev>
References: <335681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335681#issuecomment-2295857066
X-GitHub-Login: adtyars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified that the workaround of setting gdm-fingerprint pam to empty works.       
I think I was under the impression that `login` refers to all types of login including via display managers, not particularly to the login command which seems to be the case, which does make sense.
Closing the issue, thanks @JohnRTitor !

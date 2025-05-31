From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM provides a fingerprint login even if it's disabled via security.pam.services.login.fprintAuth
Date: Sat, 31 May 2025 15:09:48 +0000
Message-ID: <335681.c2925315901@nixpkgs.nixlore.dev>
In-Reply-To: <335681@nixpkgs.nixlore.dev>
References: <335681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335681#issuecomment-2925315901
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe you can disable it by setting the `gdm-fingerprint` pam config to a empty string.

Is there a way to disable gdm-fingerprint and not get a fingerprint-related error every login? I've included this line in my system configuration, and now every login attempt GDM would show me a message that fingerprint authentication has failed.

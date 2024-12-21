From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php84: 8.4.1 -> 8.4.2
Date: Sat, 21 Dec 2024 15:29:19 +0000
Message-ID: <366736.c2558152116@nixpkgs.nixlore.dev>
In-Reply-To: <366736@nixpkgs.nixlore.dev>
References: <366736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366736#issuecomment-2558152116
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it should have been backported.

However, the rule in place in Nixpkgs is to backport only for security reason, in this case this is a bugfix release, why would we backport it? 

I understand that it will be much easier when there will be a security problem so we don't have to deal manually with conflicts, but then we should perhaps write this exception to the rule in the documentation?

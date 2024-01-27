From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS with systemd-boot results in "security hole" warnings
Date: Sat, 27 Jan 2024 20:06:37 +0000
Message-ID: <279362.c1913322256@nixpkgs.nixlore.dev>
In-Reply-To: <279362@nixpkgs.nixlore.dev>
References: <279362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279362#issuecomment-1913322256
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooof. That's a nasty footgun. Do you have any examples of NixOS configs that encrypt boot? I actually would be interested in doing that! It's useful for anti-tampering as well.

Also, for those who are interested, I can think of two other maybe-options:

- change permissions on `/boot` mount directory
- Deny access to entire process tree except root using a MAC like SELinux.

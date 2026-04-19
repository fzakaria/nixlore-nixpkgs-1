From: "jim3692" <jim3692@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Sun, 19 Apr 2026 18:42:31 +0000
Message-ID: <373790.c4276565917@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-4276565917
X-GitHub-Login: jim3692
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working. I got the GUI showing thanks to @auroraanna comment, and I figured out how to deal with libseccomp and PATH issues.

Unfortunately, my changes were made in an attempt to create a Flake for bubblejail 0.10.2:
https://github.com/jim3692/bubblejail/pull/1

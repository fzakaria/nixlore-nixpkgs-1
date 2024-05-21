From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot mount bcachefs from lvm raid0 device
Date: Tue, 21 May 2024 09:39:34 +0000
Message-ID: <313350.c2122207618@nixpkgs.nixlore.dev>
In-Reply-To: <313350@nixpkgs.nixlore.dev>
References: <313350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313350#issuecomment-2122207618
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it an encrypted setup?

Can you [try it](https://github.com/JohnRTitor/nix-conf/commit/548266675584fcfc63b4eb4c2dbbe1cfc2abd64f) with the updated upstream patch?

Test for both master and 1.7.0 branch

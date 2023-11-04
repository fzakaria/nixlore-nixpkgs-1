From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Sat, 04 Nov 2023 01:45:18 +0000
Message-ID: <265056.c1793292096@nixpkgs.nixlore.dev>
In-Reply-To: <265056@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#issuecomment-1793292096
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was my first instinct as well. I'll revert the module creation and add a note.
Edit: I've also been suggested to use udev rules in some capacity, and I think the upstream requires it as well.

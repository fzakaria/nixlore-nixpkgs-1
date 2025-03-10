From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/systemd: enable tracefs
Date: Mon, 10 Mar 2025 17:27:23 +0000
Message-ID: <388751.c2711326812@nixpkgs.nixlore.dev>
In-Reply-To: <388751@nixpkgs.nixlore.dev>
References: <388751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388751#issuecomment-2711326812
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a discussion on Matrix, we decided that it would be best to make it go through staging next, to avoid building tests again.

As for disabling `debugfs`, that's a breaking change, and even though it is technically a security issue, we should not disable it to avoid breaking applications without proper testing beforehand.

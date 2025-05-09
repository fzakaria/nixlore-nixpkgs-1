From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Fri, 09 May 2025 15:11:15 +0000
Message-ID: <405607.r2828725025@nixpkgs.nixlore.dev>
In-Reply-To: <405607@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#pullrequestreview-2828725025
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good and works fine. Just a tiny suggestion would be to add the link to the issue above `php83.buildComposerProject2`, so it makes it easier (for maintenance reasons) to find out why the php version was pinned. But that's nitpicky, so for you to decide to do, or not :)

Reviewed-by: patka-123 <patka-123@users.noreply.github.com>

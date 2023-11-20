From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: 4.1.1 -> 4.2.0
Date: Mon, 20 Nov 2023 20:28:49 +0000
Message-ID: <268726.r1740635007@nixpkgs.nixlore.dev>
In-Reply-To: <268726@nixpkgs.nixlore.dev>
References: <268726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268726#pullrequestreview-1740635007
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this very fast PR! I haven't build it yet, but it looks good on first glance.

However, the [changes](https://lists.claws-mail.org/pipermail/users/2023-November/032391.html) are mentioning the removal of the defunctional GData plugin. Thus, might you please remove the now obsolete `"--disable-gdata-plugin` from the `configureFlags`. Otherwise, I haven't found anything which looks relevant while scanning the changes. Thanks.

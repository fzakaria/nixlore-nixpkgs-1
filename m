From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Mon, 03 Feb 2025 05:46:23 +0000
Message-ID: <375449.c2630030083@nixpkgs.nixlore.dev>
In-Reply-To: <375449@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#issuecomment-2630030083
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume the easiest way to fix valhalla is to update it to 3.5.1?

That was at least the first thing I tried and it worked. It is also the reason I'd prefer to go with your option 2 for osmscout-server. Since you already added support for 3.4.0, may I ask you to do this update? I myself don't know what would be needed for that.

> I don't really mind which route we take, as long as we try not to leave it buildable-but-broken for too long.

Maybe you could add a post installation test to make it not buildable when broken?

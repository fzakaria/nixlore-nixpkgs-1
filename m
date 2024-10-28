From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Mon, 28 Oct 2024 05:23:50 +0000
Message-ID: <351516.c2440580746@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2440580746
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, one of those issues is known and I'm looking into a proper fix in the next few days. For now, try removing mangohud and/or gamemode from your `extraPkgs`.

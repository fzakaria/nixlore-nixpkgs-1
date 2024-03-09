From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: (with enabled incus ui) Uploading an ISO in the web UI hangs on "Validating ISO"
Date: Sat, 09 Mar 2024 04:31:36 +0000
Message-ID: <294376.c1986725609@nixpkgs.nixlore.dev>
In-Reply-To: <294376@nixpkgs.nixlore.dev>
References: <294376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294376#issuecomment-1986725609
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you be willing to open a pull request to fix the incus UI? I like that your package is all encompassing, as the LXD dependency may go away in the future.

I'll look into bringing back a more friendly override. I see the problem, and should have caught this in the refactor to add LTS support. Out of curiosity what's your goal for overriding the incus package itself?

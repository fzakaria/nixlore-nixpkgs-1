From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 18 May 2025 19:44:07 +0000
Message-ID: <361571.c2889174224@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2889174224
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @williamvds Hi Avery, it still errors for me: https://gist.github.com/jwiegley/5c376a307e0054bc81e2ca2fd7738886
> 
> Is there anything else I need to change?

Hey @jwiegley, could you share your config? With the latest updates, you should hit an assertion error if `settings.webserver.api.cli_pw` isn't set to true, which is what fixes this authentication issue

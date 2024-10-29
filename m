From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Tue, 29 Oct 2024 18:49:33 +0000
Message-ID: <349469.c2445078660@nixpkgs.nixlore.dev>
In-Reply-To: <349469@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#issuecomment-2445078660
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phaer btw webkit doesn't work on linux in master, I was manage to start it only when I set PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=1 but after that it fails anyway, probably some dependencies were missed.

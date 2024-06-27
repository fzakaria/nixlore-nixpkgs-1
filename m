From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Thu, 27 Jun 2024 03:37:52 +0000
Message-ID: <316526.c2193347704@nixpkgs.nixlore.dev>
In-Reply-To: <316526@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2193347704
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 The behavior you described is exactly what is expected when you run the program out of `./result`. This is because the xdg-mime-info for the globalprotect callback is not registered when testing that way. Like you guessed, installing under `environment.systemPackages` ends up installing the callback handler xdg-mime-info type. That's how I am using this on a day-to-day basis. Hope that helps.

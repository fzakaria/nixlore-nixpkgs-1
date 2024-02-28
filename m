From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Yuzu: create multiplayer service module
Date: Wed, 28 Feb 2024 17:28:00 +0000
Message-ID: <280731.c1969489399@nixpkgs.nixlore.dev>
In-Reply-To: <280731@nixpkgs.nixlore.dev>
References: <280731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280731#issuecomment-1969489399
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the very least you can use both `Environment` and `EnvironmentFile` to avoid generating the export script.

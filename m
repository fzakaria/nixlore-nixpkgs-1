From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pywalfox-native: `pywalfox install` fails
Date: Tue, 16 Jan 2024 21:00:42 +0000
Message-ID: <281377.c1894505024@nixpkgs.nixlore.dev>
In-Reply-To: <281377@nixpkgs.nixlore.dev>
References: <281377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281377#issuecomment-1894505024
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @tsandrini and @auctumnus, by the error message, it says the nix store is read only, perhaps you need to check the nix store permission / use root?

From: "da-luce" <da-luce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Tue, 14 Jan 2025 22:24:45 +0000
Message-ID: <373316.c2591233030@nixpkgs.nixlore.dev>
In-Reply-To: <373316@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#issuecomment-2591233030
X-GitHub-Login: da-luce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Good point. Should have been passing as a CLI arg and not baked into the build file in the first place. Removed `-no-pie` flag.
